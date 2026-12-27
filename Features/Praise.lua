local _, ns = ...
local Data = ns.Data

--[[
    Reacting to a stranger's buff: the thanks cooldowns, the emote target, and
    the print, sound, whisper and emote the Give Thanks panel offers.
    Buff-Tracking classifies the event and calls ns.HandleStrangersBuff.
]]

--------------------------------------------------------------------------------
-- State
--------------------------------------------------------------------------------

local sessionCooldowns = {}

--[[
    Praise held back by combat: [sourceGUID] = { name, spellIDs, seen }, one
    entry per player with every buff they cast in order (seen marks those
    already listed), so a player who buffs you several times in
    a fight is thanked once. Sent by ns.FlushCombatThanks when combat ends. In
    memory only. holdingThanks holds praise out of combat too, while
    Buff-Tracking catches up on a fight (ns.HoldCombatThanks).
]]
local combatThanks = {}
local holdingThanks = false

--------------------------------------------------------------------------------
-- Cooldowns
--------------------------------------------------------------------------------

local function IsOnCooldown(guid)
	local now = GetTime()
	local expiresAt = sessionCooldowns[guid]
	return expiresAt and expiresAt > now
end

local function SetCooldown(guid, duration)
	local now = GetTime()
	--[[
	    Opportunistic sweep: drop lapsed entries so the table can't grow unbounded
	    across a long session (one key per distinct source/recipient reacted to).
	    Clearing an existing field mid-pairs is defined behavior in Lua.
	]]
	for key, expiresAt in pairs(sessionCooldowns) do
		if expiresAt <= now then
			sessionCooldowns[key] = nil
		end
	end
	sessionCooldowns[guid] = now + duration
end

--[[
    Per-recipient whisper throttle. Whispers go to OTHER players, so unlike the
    self-only prints (which fire on every buff) they must not repeat: a player who
    rebuffs you several times is thanked at most once per window, which also keeps
    us clear of Blizzard's whisper spam squelch. Keyed by GUID under a "whisper:"
    namespace so it never collides with the thanks cooldowns on the same
    GUID, and it sits underneath the user-set thanks cooldowns as a floor they
    cannot lower. Checks and stamps in one call, and only stamps when a whisper is
    actually cleared to send, so the window is measured from the last whisper we sent.
]]
local WHISPER_COOLDOWN = 45
local function TryWhisperCooldown(guid)
	if not guid then
		return true
	end
	local key = "whisper:" .. guid
	if IsOnCooldown(key) then
		return false
	end
	SetCooldown(key, WHISPER_COOLDOWN)
	return true
end

--[[
    The Give Thanks panel's overall praise limit: one key for the whole feature,
    since it asks "how recently did I praise ANYONE", not "how recently did I
    praise this player" (that is the per-source "praise:<guid>" key).
]]
local PRAISE_OVERALL_KEY = "praise:all"

-- Diagnostics reads this: whether the overall, per-source and whisper throttles would hold praise back now. Never stamps.
function ns.GetPraiseCooldownState(guid)
	local overall = IsOnCooldown(PRAISE_OVERALL_KEY) and true or false
	local source = guid and IsOnCooldown("praise:" .. guid) and true or false
	local whisper = guid and IsOnCooldown("whisper:" .. guid) and true or false
	return overall, source, whisper
end

--[[
    Diagnostics reads this: how many players have praise waiting for combat to
    end, how many buffs they cast, and whether praise is held out of combat
    while Buff-Tracking catches up on a fight. Never changes them.
]]
function ns.GetCombatThanksState()
	local players, buffs = 0, 0
	for _, entry in pairs(combatThanks) do
		players = players + 1
		buffs = buffs + #entry.spellIDs
	end
	return players, buffs, holdingThanks
end

--------------------------------------------------------------------------------
-- Emote Target
--------------------------------------------------------------------------------

--[[
    Could this unit actually witness an emote? Holding a unit token proves the
    buffer exists, not that they are anywhere near you -- a party member who
    zoned into a dungeon, or ran two zones ahead, is still "party2".

    Two gates, both cheap. UnitIsVisible is the coarse one: it goes false the
    moment the client stops tracking the object, which is exactly the different
    zone / different instance / different continent case. UnitInRange is the
    tighter one at roughly spell range, but it answers only for group members --
    its second return says whether it checked at all, so a stranger falls
    through to the visibility verdict instead of to a bogus false.

    Deliberately looser than true emote range (emote text broadcasts at say
    range, far shorter than either check). Nothing in the API measures that, and
    erring loose costs an emote nobody sees, while erring tight silently drops
    thanks the buffer WAS standing there for -- the worse failure for an add-on
    whose whole job is thanking people.

    On WoW Forever UnitInRange answers a stranger with secret booleans even out
    of combat, and a boolean test on one errors. A secret verdict counts as
    "didn't check", the same as a stranger on the other flavors.
]]
local function CanWitnessEmote(unit)
	if not UnitExists(unit) or not UnitIsVisible(unit) then
		return false
	end
	local inRange, checkedRange = UnitInRange(unit)
	if ns.IsPlain(checkedRange) and ns.IsPlain(inRange) and checkedRange then
		return inRange
	end
	return true
end

--[[
    The nameplate showing this GUID, or nil. A stranger standing near you who
    is not your target, focus or mouseover is reachable only through their
    nameplate, so it is checked before falling back to their name.
]]
local MAX_NAMEPLATES = 40

local function GetNameplateByGUID(guid)
	if not guid then
		return nil
	end
	for i = 1, MAX_NAMEPLATES do
		local plate = "nameplate" .. i
		if UnitExists(plate) and ns.UnitHasGUID(plate, guid) then
			return plate
		end
	end
	return nil
end

--[[
    Best emote direction for a buffer: their unit token when we hold one (a
    group, pointed-at or nameplate token), else their bare character name.
    The name is the weak path: on WoW Forever a shortened name can fail to
    resolve and degrade to the undirected emote, so any token wins over it.
    The client resolves a name to any player it can
    currently see -- but only the bare form, never the combat log's cross-realm
    "Name-Realm", so the realm is stripped. Worst realistic miss is two visible
    same-named players from different realms, which just salutes the wrong twin.

    Returning nil means "do not emote", not "emote undirected" -- DoRandomEmote
    enforces that. A unit token we hold but that cannot witness the emote is
    dropped here rather than degraded, because degrading it produces "You thank
    everyone around you." aimed at nobody.

    Caveat on the name branch: no API pre-tests whether a name will resolve, and
    C_ChatInfo.PerformEmote does not report how it resolved one, so an absent
    stranger still reaches it as a name and still degrades to the undirected
    emote. That
    hole closes only by dropping the name fallback entirely, which would also
    drop the ordinary case of a stranger buffing you while standing right there
    untargeted -- the add-on's most common thank of all.
]]
local function ResolveEmoteTarget(guid, name)
	local unit = ns.GetUnitByGUID(guid) or GetNameplateByGUID(guid)
	if unit then
		return CanWitnessEmote(unit) and unit or nil
	end
	if name then
		return Ambiguate(name, "short")
	end
	return nil
end

--------------------------------------------------------------------------------
-- Buff Handlers
--------------------------------------------------------------------------------

--[[
    The Give Thanks whisper boxes, in order. Each whisper picks one of the
    filled ones at random, so the same line every time doesn't read like a bot;
    an empty box is skipped. Nil when all are empty.
]]
local WHISPER_FIELDS = { "whisperMessage", "whisperMessage2", "whisperMessage3" }

local function PickWhisper(db)
	local filled = {}
	for _, field in ipairs(WHISPER_FIELDS) do
		local message = db[field]
		if message and message ~= "" then
			filled[#filled + 1] = message
		end
	end
	if #filled == 0 then
		return nil
	end
	return filled[math.random(#filled)]
end

--[[
    Send the praise: the thank-you whisper, the emote, or both. Every gate -- the
    toggles, the cooldowns, the whisper throttle, the combat check -- is settled
    by the caller before the timer is armed, so the Thanks Delay holds back
    delivery only; a burst of buffs can't slip past a cooldown by landing inside
    the delay window.

    Two things are deliberately decided late instead, when the emote actually
    fires. The emote blockers (ns.GetEmoteBlocker: combat, a cast in progress,
    a fishing pole in hand), because the Thanks Delay is long enough to start a
    fight or a cast. And the emote target: ResolveEmoteTarget hands
    back a live unit token, and "target", "focus", and "mouseover" all name
    whoever you are pointing at in that instant -- resolve it early and a delayed
    emote thanks whoever you moved on to. A buffer with no unit token degrades
    to their bare name, and nil means no emote at all; a bare name the client
    can't resolve still falls back to the undirected emote (see
    ResolveEmoteTarget).
]]
local function DeliverPraise(db, guid, name, link, whisperAllowed, emoteAllowed)
	local function Praise()
		-- Switched off during the Thanks Delay: nothing goes out.
		if not db.enabled then
			return
		end
		if whisperAllowed then
			ns:WhisperThanks(name, link, PickWhisper(db))
		end
		if emoteAllowed and not ns.GetEmoteBlocker() then
			ns:DoRandomEmote(db.emotes, ResolveEmoteTarget(guid, name))
		end
	end

	local delay = db.praiseDelayEnabled and db.praiseDelay or 0
	if delay > 0 then
		C_Timer.After(delay, Praise)
	else
		Praise()
	end
end

--[[
    The praise itself, once a buff has cleared every check that doesn't wait:
    the two thanks cooldowns, the whisper throttle and the emote blockers, then
    the delivery.
]]
local function TryPraise(db, sourceGUID, sourceName, link)
	--[[
        Two thanks cooldowns, both user settings: the overall one keeps a
        mass-buff moment from turning into a chain of thank-yous, the per-source
        one keeps a single player from being praised over and over. Neither is
        spent unless praise is cleared to go out, so a buff that arrives while you
        are casting or fishing with emotes as your only praise costs nothing. The
        per-recipient whisper throttle sits on top as a floor no setting can
        lower, so a short cooldown can't whisper someone into the server's chat
        squelch.
    ]]
	local sourceKey = "praise:" .. sourceGUID
	if IsOnCooldown(PRAISE_OVERALL_KEY) or IsOnCooldown(sourceKey) then
		return
	end

	local whisperAllowed = db.whisperEnabled and PickWhisper(db) and TryWhisperCooldown(sourceGUID)
	local emoteAllowed = #ns.GetPickableEmotes(db.emotes) > 0 and not ns.GetEmoteBlocker()
	if not whisperAllowed and not emoteAllowed then
		return
	end

	if db.praiseCooldown and db.praiseCooldown > 0 then
		SetCooldown(PRAISE_OVERALL_KEY, db.praiseCooldown)
	end
	-- Once per Session never runs out; the in-memory table is cleared by a /reload.
	SetCooldown(sourceKey, db.cooldown == Data.ONCE_PER_SESSION and math.huge or db.cooldown)

	DeliverPraise(db, sourceGUID, sourceName, link, whisperAllowed, emoteAllowed)
end

local function HandleStrangersBuff(sourceGUID, sourceName, spellID)
	-- Drive-By Buffs, on its own switch: its macro aims at whoever this was, at their level, and its window lists them.
	if ns.IsFeatureOn("buffBack") then
		ns.SetBuffBackTarget(sourceName, sourceGUID)
		ns.NoteFavor(sourceGUID, sourceName)
	end

	local db = ns.db.profile.strangers
	if not db.enabled then
		return
	end

	-- nil means the buff isn't on you; a live buff may still report 0 (no timer).
	local duration = ns.GetBuffDuration("player", spellID)
	if not duration then
		return
	end

	-- Too short to be worth reacting to at all: no notification and no praise.
	if db.minBuffDuration and db.minBuffDuration > 0 and duration > 0 and duration < db.minBuffDuration then
		return
	end

	local link = ns.GetBuffLink(spellID)

	--[[
	    Notifications are self-only and fire for every qualifying buff, in or out of
	    combat. Only the praise below answers to the cooldowns and the delay.
	]]
	if db.printEnabled then
		ns:AnnounceStranger(sourceGUID, sourceName, link)
	end

	if db.soundEnabled then
		ns.PlayBuffSound()
	end

	-- Remembered for the Ignored Buffs picker, which can then offer it after it wears off.
	ns.RecordRecentBuff(sourceGUID, sourceName, spellID)

	-- An ignored buff still notifies you; it just never thanks anyone.
	if ns.IsBuffIgnored(spellID) then
		return
	end

	--[[
	    In combat, or while Buff-Tracking catches up on a fight, the praise waits
	    (ns.FlushCombatThanks); the notifications above don't. Every buff the
	    player cast is kept, so one that wore off can't cost them the thank-you
	    another still earns.
	]]
	if InCombatLockdown() or holdingThanks then
		local entry = combatThanks[sourceGUID]
		if not entry then
			entry = { spellIDs = {}, seen = {} }
			combatThanks[sourceGUID] = entry
		end
		entry.name = sourceName
		if not entry.seen[spellID] then
			entry.seen[spellID] = true
			entry.spellIDs[#entry.spellIDs + 1] = spellID
		end
		return
	end

	TryPraise(db, sourceGUID, sourceName, link)
end

ns.HandleStrangersBuff = HandleStrangersBuff

--[[
    Dispels & Cures: a player outside your group cleared a debuff off you with
    spellID. The same reaction as a buff -- print, sound, then the praise under
    the same cooldowns, delay and combat hold -- with the cure's link as
    {spell}. A cure leaves no buff behind, so the minimum buff duration,
    Ignored Buffs and Drive-By Buffs' target don't apply.
]]
function ns.HandleStrangersCure(sourceGUID, sourceName, spellID)
	local db = ns.db.profile.strangers
	if not (db.enabled and db.dispelsEnabled) then
		return
	end

	local link = ns.GetBuffLink(spellID)
	if db.printEnabled then
		ns:AnnounceStrangerCure(sourceGUID, sourceName, link)
	end
	if db.soundEnabled then
		ns.PlayBuffSound()
	end

	if InCombatLockdown() or holdingThanks then
		local entry = combatThanks[sourceGUID]
		if not entry then
			entry = { spellIDs = {}, seen = {} }
			combatThanks[sourceGUID] = entry
		end
		entry.name = sourceName
		entry.cureSpellID = spellID
		return
	end

	TryPraise(db, sourceGUID, sourceName, link)
end

--[[
    Buff-Tracking's post-combat catch-up holds praise while it hands over the
    fight's buffs, then flushes, so each player is thanked once however many
    buffs they cast.
]]
function ns.HoldCombatThanks(hold)
	holdingThanks = hold and true or false
end

--[[
    Combat has ended: send the praise it held back, one per player, under the
    same switches, Ignored Buffs and cooldowns as any other. A player is
    thanked if any buff they cast is still on you and not ignored; one whose
    buffs all wore off during the fight is let go, unless they also cured you
    (Dispels & Cures), which is thanked with the cure. The print and the sound
    already went out when each buff landed.
]]
function ns.FlushCombatThanks()
	if InCombatLockdown() or not next(combatThanks) then
		return
	end
	local held = combatThanks
	combatThanks = {}
	local db = ns.db and ns.db.profile.strangers
	if not (db and db.enabled) then
		return
	end
	for sourceGUID, entry in pairs(held) do
		local praised = false
		for _, spellID in ipairs(entry.spellIDs) do
			if not ns.IsBuffIgnored(spellID) and ns.GetBuffDuration("player", spellID) then
				TryPraise(db, sourceGUID, entry.name, ns.GetBuffLink(spellID))
				praised = true
				break
			end
		end
		if not praised and entry.cureSpellID and db.dispelsEnabled then
			TryPraise(db, sourceGUID, entry.name, ns.GetBuffLink(entry.cureSpellID))
		end
	end
end
