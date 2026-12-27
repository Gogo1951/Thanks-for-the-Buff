local ADDON_NAME, ns = ...
-- luacheck: read globals GetPhysicalScreenSize UISpecialFrames

--[[
    TFTB's half of the Diagnostic Tools panel. Diagnostics/Diagnostics-Kit.lua,
    which loads first, is the panel, the runner, the Event Log and every shared
    report; this file only describes the add-on to it: the API rows, the Event
    Log's filters, the context probes, the name lookups, the Message Length
    report and the data files, gathered into ns.DIAGNOSTIC_REPORTS_OWN at the
    bottom.
]]

local GetClientHeader = ns.GetDiagnosticClientHeader

--------------------------------------------------------------------------------
-- API Endpoints
--------------------------------------------------------------------------------

--[[
    Existence and shape checks only: read-only, no side effects, no protected
    calls. One row per API TFTB actually calls or guards, wherever it lives --
    nothing incidental, and nothing the add-on does not use.

    Every modern/legacy pair the add-on still picks between is listed as both
    halves: Wave to Friends' mouse-focus read (GetMouseFoci, or GetMouseFocus)
    and the macro caps (Constants.MacroConsts, or the two globals). Rows for one
    flavor's buff detection and name reads are added only on that flavor,
    below. A FAIL on one half is the report working rather than a defect: the
    pair tells a bug report which branch that client took. The kit's own reads
    (Other Add-ons, Event Registration, the Taint Log and Validate Data) are
    its rows, not these.
]]
local function HasFunction(namespace, name)
	return function()
		local library = _G[namespace]
		return type(library) == "table" and type(library[name]) == "function"
	end
end

local function HasGlobalFunction(name)
	return function()
		return type(_G[name]) == "function"
	end
end

ns.DIAGNOSTIC_API_CHECKS = {
	-- { label, testFunction }
	-- The version and the flavor, both read from the TOC.
	{ "C_AddOns.GetAddOnMetadata", HasFunction("C_AddOns", "GetAddOnMetadata") },
	{ "C_Seasons.GetActiveSeason", HasFunction("C_Seasons", "GetActiveSeason") },
	{
		"Enum.SeasonID.SeasonOfDiscovery",
		function()
			return type(Enum) == "table" and type(Enum.SeasonID) == "table" and Enum.SeasonID.SeasonOfDiscovery ~= nil
		end,
	},
	{ "Settings.OpenToCategory", HasFunction("Settings", "OpenToCategory") },
	{ "InCombatLockdown", HasGlobalFunction("InCombatLockdown") },
	{ "C_Timer.After", HasFunction("C_Timer", "After") },
	{ "C_Spell.GetSpellName", HasFunction("C_Spell", "GetSpellName") },
	-- Tracked Abilities' row tooltips.
	{ "C_Spell.GetSpellDescription", HasFunction("C_Spell", "GetSpellDescription") },
	{ "C_Spell.GetSpellLink", HasFunction("C_Spell", "GetSpellLink") },
	-- Ignored Buffs' row icons.
	{ "C_Spell.GetSpellTexture", HasFunction("C_Spell", "GetSpellTexture") },
	{ "C_UnitAuras.GetBuffDataByIndex", HasFunction("C_UnitAuras", "GetBuffDataByIndex") },
	{ "issecretvalue", HasGlobalFunction("issecretvalue") },
	{ "GetPlayerInfoByGUID", HasGlobalFunction("GetPlayerInfoByGUID") },
	{ "Ambiguate", HasGlobalFunction("Ambiguate") },
	{ "C_ChatInfo.SendChatMessage", HasFunction("C_ChatInfo", "SendChatMessage") },
	{ "C_ChatInfo.PerformEmote", HasFunction("C_ChatInfo", "PerformEmote") },
	-- The emote catalog reads both when present and falls back without them.
	{
		"MAXEMOTEINDEX (guarded)",
		function()
			return type(MAXEMOTEINDEX) == "number"
		end,
	},
	{
		"TextEmoteSpeechList (guarded)",
		function()
			return type(TextEmoteSpeechList) == "table"
		end,
	},
	-- Emote blockers: a cast in progress, a fishing pole in hand.
	{ "UnitCastingInfo", HasGlobalFunction("UnitCastingInfo") },
	{ "UnitChannelInfo", HasGlobalFunction("UnitChannelInfo") },
	{ "GetInventoryItemID", HasGlobalFunction("GetInventoryItemID") },
	{ "C_Item.GetItemInfoInstant", HasFunction("C_Item", "GetItemInfoInstant") },
	{ "UnitIsVisible", HasGlobalFunction("UnitIsVisible") },
	{ "UnitInRange", HasGlobalFunction("UnitInRange") },
	{ "CreateMacro", HasGlobalFunction("CreateMacro") },
	{ "EditMacro", HasGlobalFunction("EditMacro") },
	{ "DeleteMacro", HasGlobalFunction("DeleteMacro") },
	{ "GetMacroIndexByName", HasGlobalFunction("GetMacroIndexByName") },
	{ "GetNumMacros", HasGlobalFunction("GetNumMacros") },
	{ "GetMacroInfo", HasGlobalFunction("GetMacroInfo") },
	-- Drive-By Buffs rewrites its macro only when the body it reads differs.
	{ "GetMacroBody", HasGlobalFunction("GetMacroBody") },
	-- The Pick Up Macro buttons on the Thank You Button and Drive-By Buffs panels.
	{ "PickupMacro", HasGlobalFunction("PickupMacro") },
	-- The macro slot caps: Constants.MacroConsts where the client ships it, else the two globals, else 120 and 30.
	{
		"Constants.MacroConsts (guarded)",
		function()
			return type(Constants) == "table" and type(Constants.MacroConsts) == "table"
		end,
	},
	{
		"MAX_ACCOUNT_MACROS / MAX_CHARACTER_MACROS (legacy)",
		function()
			return type(MAX_ACCOUNT_MACROS) == "number" and type(MAX_CHARACTER_MACROS) == "number"
		end,
	},
	-- The Drive-By Buffs macro's rank for the buffer's level: the level each rank is learned at, and the rank text the macro adds.
	{ "C_Spell.GetSpellLevelLearned (guarded)", HasFunction("C_Spell", "GetSpellLevelLearned") },
	{ "C_Spell.GetSpellSubtext", HasFunction("C_Spell", "GetSpellSubtext") },
	{ "PlaySoundFile", HasGlobalFunction("PlaySoundFile") },
	-- Wave to Friends: who counts, and the resting rule.
	{ "C_FriendList.IsFriend", HasFunction("C_FriendList", "IsFriend") },
	{ "C_BattleNet.GetAccountInfoByGUID", HasFunction("C_BattleNet", "GetAccountInfoByGUID") },
	{ "GetGuildInfo", HasGlobalFunction("GetGuildInfo") },
	{ "IsResting", HasGlobalFunction("IsResting") },
	-- Wave to Friends' mouse-focus read: GetMouseFoci where the client ships it, else GetMouseFocus.
	{ "GetMouseFoci", HasGlobalFunction("GetMouseFoci") },
	{ "GetMouseFocus (legacy)", HasGlobalFunction("GetMouseFocus") },
	-- Good News: which abilities this client has, who you cast at, and the item rows' links and labels.
	{ "C_Spell.DoesSpellExist", HasFunction("C_Spell", "DoesSpellExist") },
	-- Good News Context's known= read, which prints unreadable without it.
	{ "IsPlayerSpell", HasGlobalFunction("IsPlayerSpell") },
	{ "UnitInParty", HasGlobalFunction("UnitInParty") },
	{ "UnitInRaid", HasGlobalFunction("UnitInRaid") },
	{ "C_Item.GetItemInfo", HasFunction("C_Item", "GetItemInfo") },
	{ "C_Item.GetItemNameByID", HasFunction("C_Item", "GetItemNameByID") },
	{ "C_Item.GetItemIconByID", HasFunction("C_Item", "GetItemIconByID") },
	-- Asked at login for every item a row names, so the panel and the whisper have its name.
	{ "C_Item.RequestLoadItemDataByID", HasFunction("C_Item", "RequestLoadItemDataByID") },
	-- Tracked Abilities' class headings, which fall back to the class token without it.
	{
		"LOCALIZED_CLASS_NAMES_MALE (guarded)",
		function()
			return type(LOCALIZED_CLASS_NAMES_MALE) == "table"
		end,
	},
	-- Good News holds a whisper back while the game locks add-on chat, on a client that has the call.
	{ "C_ChatInfo.InChatMessagingLockdown (guarded)", HasFunction("C_ChatInfo", "InChatMessagingLockdown") },
	-- Display Context's screen size read.
	{ "GetPhysicalScreenSize", HasGlobalFunction("GetPhysicalScreenSize") },
	-- The context reports' sound and UI scale reads.
	{ "GetCVar", HasGlobalFunction("GetCVar") },
	-- Drive-By Buffs: who can take a buff, and the window steps aside while Good to Go's Buff Duty lists the same players.
	{ "UnitCanAssist", HasGlobalFunction("UnitCanAssist") },
	{ "C_AddOns.IsAddOnLoaded", HasFunction("C_AddOns", "IsAddOnLoaded") },
	-- The window hides as combat starts, since its icons are secure, and redraws each second while it shows.
	{ "RegisterStateDriver", HasGlobalFunction("RegisterStateDriver") },
	{ "C_Timer.NewTicker", HasFunction("C_Timer", "NewTicker") },
	-- Its icons' cooldown swipe, and the fade while the player is out of range.
	{ "C_Spell.GetSpellCooldown", HasFunction("C_Spell", "GetSpellCooldown") },
	{ "C_Spell.IsSpellInRange", HasFunction("C_Spell", "IsSpellInRange") },
	-- The window's and the menu's Put Drive-By Buffs on Your Bars row shows until the macro is on a bar.
	{ "GetActionInfo", HasGlobalFunction("GetActionInfo") },
	{ "GetActionText", HasGlobalFunction("GetActionText") },
	-- A Thank You key press that did nothing says why center screen, and prints to chat without it.
	{
		"UIErrorsFrame (guarded)",
		function()
			return type(UIErrorsFrame) == "table" and type(UIErrorsFrame.AddMessage) == "function"
		end,
	},
	-- The Get Good to Go window names Cmd+C on a Mac, and Ctrl+C without it.
	{ "IsMacClient (guarded)", HasGlobalFunction("IsMacClient") },
}

--[[
    Each flavor's buff detection, probed only where it runs: WoW Forever and
    Retail read UNIT_AURA and name a caster out of nameplate range from its
    GUID, and ask C_Secrets before every read; every other flavor reads the
    combat log, which on Classic Era and TBC Anniversary also names who cured
    you (Dispels & Cures); WoW Forever matches a nearby player's cure cast to
    a debuff leaving you instead. Wave to Friends' Custom List reads a WoW Forever name's surname
    through UnitNameUnmodified, and a realm client's home realm through
    GetNormalizedRealmName; both skip the read where the client lacks it.
]]
if ns.FLAVOR == "Camelot" then
	local checks = ns.DIAGNOSTIC_API_CHECKS
	checks[#checks + 1] = { "UnitNameUnmodified (guarded)", HasGlobalFunction("UnitNameUnmodified") }
	-- Dispels & Cures reads the debuffs on you, to see one a nearby player's cure took off.
	checks[#checks + 1] = { "C_UnitAuras.GetDebuffDataByIndex", HasFunction("C_UnitAuras", "GetDebuffDataByIndex") }
else
	local checks = ns.DIAGNOSTIC_API_CHECKS
	checks[#checks + 1] = { "GetNormalizedRealmName (guarded)", HasGlobalFunction("GetNormalizedRealmName") }
end
if ns.FLAVOR == "Camelot" or ns.FLAVOR == "Mainline" then
	local checks = ns.DIAGNOSTIC_API_CHECKS
	checks[#checks + 1] = { "C_UnitAuras.GetAuraCasterGUID", HasFunction("C_UnitAuras", "GetAuraCasterGUID") }
	checks[#checks + 1] = { "UnitNameFromGUID", HasGlobalFunction("UnitNameFromGUID") }
	checks[#checks + 1] =
		{ "C_Secrets.ShouldUnitIdentityBeSecret", HasFunction("C_Secrets", "ShouldUnitIdentityBeSecret") }
	checks[#checks + 1] = { "C_Secrets.ShouldAurasBeSecret", HasFunction("C_Secrets", "ShouldAurasBeSecret") }
else
	local checks = ns.DIAGNOSTIC_API_CHECKS
	checks[#checks + 1] = { "CombatLogGetCurrentEventInfo", HasGlobalFunction("CombatLogGetCurrentEventInfo") }
	checks[#checks + 1] = {
		"COMBATLOG_OBJECT_* affiliation / reaction / type flags",
		function()
			return COMBATLOG_OBJECT_TYPE_PLAYER ~= nil
				and COMBATLOG_OBJECT_REACTION_FRIENDLY ~= nil
				and COMBATLOG_OBJECT_AFFILIATION_MINE ~= nil
				and COMBATLOG_OBJECT_AFFILIATION_PARTY ~= nil
				and COMBATLOG_OBJECT_AFFILIATION_RAID ~= nil
				and COMBATLOG_OBJECT_AFFILIATION_OUTSIDER ~= nil
		end,
	}
	checks[#checks + 1] = {
		"bit.band",
		function()
			return type(bit) == "table" and type(bit.band) == "function"
		end,
	}
end

--------------------------------------------------------------------------------
-- Buff Reactions Context
--------------------------------------------------------------------------------

--[[
    The probes read feature state through the accessors the feature files
    expose (ns.IsBuffTrackingReady, ns.GetPraiseCooldownState,
    ns.GetThankYouIcon and the like), so a report shows the values the features
    act on rather than a copy of their logic.
]]

-- The add-on's own example reports, appended to the shared Event Log intro.
ns.DIAGNOSTIC_EVENT_EXAMPLES =
	"Best for 'nobody got thanked' reports. It records each buff that lands on you, decoded: the spell, who cast it, how long it lasts, and, off WoW Forever and Retail, whether the combat log calls them a friendly player outside your group. On WoW Forever and Retail it records each buff added to you with the gate, if any, that kept TFTB from reading it, and who cast each one it read; a buff that reads 'in combat' is read once combat ends. For 'nobody got waved at' reports, each time you mouse over someone records UPDATE_MOUSEOVER_UNIT; with none, the game never told TFTB. For 'my Good News whisper never went out' reports (Good News isn't on WoW Forever or Retail), each cast of an ability Good News tracks records UNIT_SPELLCAST_SENT, naming who you cast at, then UNIT_SPELLCAST_SUCCEEDED once it goes off, and each revive of yours records RESURRECT, which a Jumper Cables whisper waits for; every other cast is only counted, at the end. For 'nobody got thanked for curing me' reports, on Classic Era and TBC Anniversary each debuff a player clears off you records DISPEL, with the spell, who cast it and the debuff it cleared; on WoW Forever each nearby cast of a cure records UNIT_SPELLCAST_SUCCEEDED, and each one TFTB pairs with a debuff leaving you records CURED. For 'the Drive-By Buffs window missed someone' reports, PLAYER_TARGET_CHANGED records each new target it redraws for. For 'I buffed them from the Drive-By Buffs window and they stayed on it' reports, a cast from one of its icons records UNIT_SPELLCAST_SUCCEEDED once it goes off; with none, TFTB never saw it go off. For 'my thanks came late' and 'my Drive-By Buffs macro still aims at the old player' reports, PLAYER_REGEN_ENABLED records each time combat ends, when the thanks combat held back go out and a macro edit it held back goes through."

--[[
    How many emotes a list has picked, out of how many this client offers, and
    how many picks this client can't perform. Those are skipped when the random
    pick is made, so they only matter when they are all a list has.
]]
local function EmotesPicked(emotes)
	local picked, missing = 0, 0
	if type(emotes) == "table" then
		for token, on in pairs(emotes) do
			if on then
				picked = picked + 1
				if not ns.IsClientEmote(token) then
					missing = missing + 1
				end
			end
		end
	end
	local text = string.format("%d/%d", picked, #ns.GetEmoteCatalog())
	if missing > 0 then
		text = text .. string.format(" (%d NOT ON CLIENT)", missing)
	end
	return text
end

-- Same-Player Cooldown as the feature reads it: seconds, or Once per Session.
local function SourceCooldownText(seconds)
	if seconds == ns.Data.ONCE_PER_SESSION then
		return "once per session"
	end
	return tostring(seconds)
end

-- A whisper's length, or none when it is empty and so never sent.
local function WhisperLength(message)
	if type(message) == "string" and message ~= "" then
		return string.format("%d bytes", #message)
	end
	return "none"
end

--[[
    The buffs Give Thanks never thanks for on this character -- the All
    Characters list and this character's own, one call each -- by ID and this
    client's name for each. A buff on the list still prints and plays the sound; it only goes
    unthanked, which is a "nobody got thanked" report on its own.
]]
local function IgnoredBuffLines(lines, ignoredBuffs, scopeName)
	local ids = {}
	for spellId, on in pairs(type(ignoredBuffs) == "table" and ignoredBuffs or {}) do
		if on and type(spellId) == "number" then
			ids[#ids + 1] = spellId
		end
	end
	table.sort(ids)
	lines[#lines + 1] =
		string.format("Ignored buffs (%s): %d (each still notifies you, but is never thanked)", scopeName, #ids)
	for _, spellId in ipairs(ids) do
		lines[#lines + 1] = string.format("  %d %s", spellId, C_Spell.GetSpellName(spellId) or "NOT ON CLIENT")
	end
end

--[[
    How this client's emotes sort into the Give Thanks panel's groups, read
    through ns.GetEmoteGroup as the panel reads them. Every emote lands in Text
    when this flavor's Emote-Groups file never loaded, which empties the other
    groups.
]]
local function EmoteGroupsLine()
	local counts = {}
	for _, emote in ipairs(ns.GetEmoteCatalog()) do
		local group = ns.GetEmoteGroup(emote.token)
		counts[group] = (counts[group] or 0) + 1
	end
	local parts = {}
	for _, group in ipairs(ns.Data.EMOTE_GROUPS) do
		parts[#parts + 1] = string.format("%s=%d", group, counts[group] or 0)
	end
	return string.format(
		"Emote groups (%s/Emote-Groups-%s.lua %s): %s",
		tostring(ns.DATA_FOLDER),
		tostring(ns.DATA_FOLDER),
		type(ns.EMOTE_GROUP_BY_TOKEN) == "table" and "loaded" or "MISSING",
		table.concat(parts, " ")
	)
end

--[[
    The strangers' buffs Give Thanks reacted to since login, newest first, as
    Ignored Buffs' picker lists them (ns.GetRecentBuffs): one entry per buff,
    recorded once it is found on you and lasts long enough, before Ignored
    Buffs and the cooldowns. None here means no buff got that far.
]]
local RECENT_BUFFS_SHOWN = 5

local function RecentBuffsLine()
	local recent = ns.GetRecentBuffs()
	if #recent == 0 then
		return "Strangers' buffs reacted to since login or /reload: none"
	end
	local names = {}
	for index = 1, math.min(#recent, RECENT_BUFFS_SHOWN) do
		local spellId = recent[index].spellId
		names[index] = string.format("%d %s", spellId, C_Spell.GetSpellName(spellId) or "NOT ON CLIENT")
	end
	return string.format(
		"Strangers' buffs reacted to since login or /reload: %d different, newest first: %s",
		#recent,
		table.concat(names, ", ")
	)
end

-- Whether the game is holding add-on chat back right now, on a client that can say.
local function ChatLockdownText()
	if not C_ChatInfo.InChatMessagingLockdown then
		return "no such call on this client"
	end
	local locked = C_ChatInfo.InChatMessagingLockdown()
	return ns.IsPlain(locked) and tostring(locked and true or false) or "<secret>"
end

-- A value that may be secret on WoW Forever or Retail, as text that never tests it.
local function PlainText(value)
	if ns.IsPlain(value) then
		return tostring(value)
	end
	return "<secret>"
end

--[[
    How this flavor learns who cured you, if it can. On WoW Forever a cure is
    a nearby player's cast on ns.CURE_SPELLS matched to a debuff of a type it
    clears leaving you, out of combat, so it also says how many cure spells
    this client's data holds and how many debuffs on you it is watching (none
    while you carry no curable debuff, or before an aura update was read).
]]
local function DispelsLine()
	if ns.DISPELS_FROM_COMBAT_LOG then
		return "read from the combat log"
	end
	if not ns.DISPELS_FROM_CASTS then
		return "not on this client"
	end
	local watched = ns.GetCureDebuffs and ns.CountDiagnosticKeys(ns.GetCureDebuffs())
	return string.format(
		"nearby players' cure casts matched to a debuff leaving you, out of combat only; cure spells %s, curable debuffs on you watched %s",
		type(ns.CURE_SPELLS) == "table" and tostring(ns.CountDiagnosticKeys(ns.CURE_SPELLS)) or "MISSING",
		watched and tostring(watched) or "Dispels-Cures.lua NOT LOADED"
	)
end

--[[
    Who the player has targeted and whether TFTB would praise them right now:
    the Thank You Button's player, self and faction checks, whether they're
    friendly and in your party or raid (Give Thanks reacts only to friendly
    players outside it), whether they could see an emote (visible, and in range
    where the client checks that, as Praise.lua's CanWitnessEmote reads them),
    and the per-source praise and whisper throttles for that GUID. A target
    whose identity is secret (WoW Forever and Retail) is reported as such and never read
    further.
]]
local function CurrentTargetLine()
	if not UnitExists("target") then
		return "Current target: none"
	end
	if ns.IsUnitIdentitySecret("target") then
		return "Current target: identity secret"
	end
	local playerFaction, targetFaction = UnitFactionGroup("player"), UnitFactionGroup("target")
	local sameFaction = "<secret>"
	if ns.IsPlain(playerFaction) and ns.IsPlain(targetFaction) then
		sameFaction = tostring(playerFaction == targetFaction)
	end
	local inParty, inRaid = UnitInParty("target"), UnitInRaid("target")
	local inGroup = "<secret>"
	if ns.IsPlain(inParty) and ns.IsPlain(inRaid) then
		inGroup = tostring((inParty or inRaid) and true or false)
	end
	local inRange, checkedRange = UnitInRange("target")
	local range = "<secret>"
	if ns.IsPlain(inRange) and ns.IsPlain(checkedRange) then
		range = checkedRange and tostring(inRange and true or false) or "unchecked"
	end
	local line = string.format(
		"Current target: player=%s self=%s friend=%s sameFaction=%s inGroup=%s visible=%s inRange=%s",
		PlainText(UnitIsPlayer("target")),
		PlainText(UnitIsUnit("target", "player")),
		PlainText(UnitIsFriend("player", "target")),
		sameFaction,
		inGroup,
		PlainText(UnitIsVisible("target")),
		range
	)
	local guid = UnitGUID("target")
	if guid and ns.IsPlain(guid) then
		local _, source, whisper = ns.GetPraiseCooldownState(guid)
		line = line .. string.format(" praiseCooldown=%s whisperCooldown=%s", tostring(source), tostring(whisper))
	end
	return line
end

--[[
    The state most likely to explain a "nothing happens when I get buffed"
    report: who the player is and which profile they're on, how buffs are
    detected on this flavor and whether that path is open right now (the
    post-loading-screen pause, combat, secret auras on WoW Forever and Retail),
    how this flavor learns who cured you (Dispels & Cures), whether the game
    is holding add-on chat back, every Give Thanks switch, its whisper text,
    picked emotes, minimum duration, praise throttles, the latest strangers'
    buffs it reacted to and Ignored Buffs, how this client's emotes sort into the
    panel's groups, the sound settings the Master channel answers to, where
    /tftb goes, and what stops each Thank You button: its command, its toggle,
    its macro and the icon it wears, its whisper text and its emotes.
]]
function ns:BuildContextReport()
	local lines = { GetClientHeader(), "" }
	local db = ns.db and ns.db.profile

	local _, class = UnitClass("player")
	lines[#lines + 1] = string.format(
		"Player: %s  Class: %s  Level: %s  Faction: %s",
		UnitName("player") or "?",
		tostring(class),
		tostring(UnitLevel("player") or 0),
		tostring(UnitFactionGroup("player") or "?")
	)
	if db then
		lines[#lines + 1] = string.format(
			"Active profile: %s  Welcome message: %s",
			tostring(ns.db:GetCurrentProfile()),
			tostring(db.showWelcome)
		)
	end
	-- The route ns:OpenOptionsPanel takes for /tftb.
	local categoryID = ns.optionsFrames and ns.optionsFrames.categoryID
	lines[#lines + 1] = string.format(
		"Options panel: category id %s, opened through %s",
		tostring(categoryID),
		(type(Settings) == "table" and Settings.OpenToCategory and categoryID) and "Settings.OpenToCategory"
			or "AceConfigDialog:Open"
	)
	lines[#lines + 1] = string.format(
		"Grouped: party=%s raid=%s  InCombat=%s",
		tostring(IsInGroup() and true or false),
		tostring(IsInRaid() and true or false),
		tostring(InCombatLockdown() and true or false)
	)
	--[[
	    Set up is false when the login setup never ran. Ready is false until the
	    safety timer armed at login, and again after every loading screen, runs out.
	]]
	lines[#lines + 1] = string.format(
		"Buff tracking set up: %s  Ready (past the post-loading-screen pause): %s",
		tostring(ns.IsBuffTrackingSetUp and ns.IsBuffTrackingSetUp()),
		tostring(ns.IsBuffTrackingReady and ns.IsBuffTrackingReady())
	)
	-- A feature switched off drops the events only it needs (Core's EVENT_NEEDS); with both off nothing watches for buffs.
	lines[#lines + 1] = string.format(
		"Watching for buffs: %s (Give Thanks=%s, Drive-By Buffs=%s)  Good News=%s  Wave to Friends=%s",
		tostring(ns.IsDetectingBuffs()),
		tostring(ns.IsFeatureOn("strangers")),
		tostring(ns.IsFeatureOn("buffBack")),
		tostring(ns.IsFeatureOn("goodNews")),
		tostring(ns.IsFeatureOn("wave"))
	)
	if ns.FLAVOR == "Camelot" or ns.FLAVOR == "Mainline" then
		lines[#lines + 1] =
			"Buff detection: UNIT_AURA (no combat log for add-ons here; not read in combat or while auras are secret, so a buff that lands then is read once combat ends)"
	else
		lines[#lines + 1] = "Buff detection: combat log"
	end
	lines[#lines + 1] = string.format("Auras secret now: %s", tostring(ns.AreAurasSecret()))
	lines[#lines + 1] = "Dispels & Cures: " .. DispelsLine()
	lines[#lines + 1] = string.format(
		"Emotes held back now: %s (combat, casting or a fishing pole in hand)",
		tostring(ns.GetEmoteBlocker() or "no")
	)
	-- Only Good News checks this before it whispers; Give Thanks and the Thank You buttons send regardless.
	lines[#lines + 1] = string.format(
		"Add-on chat held back now: %s (Give Thanks and the Thank You buttons don't check this before they whisper)",
		ChatLockdownText()
	)
	-- A held thank-you goes out when combat ends; one that's missing here was never queued.
	if ns.GetCombatThanksState then
		local players, buffs, holding = ns.GetCombatThanksState()
		lines[#lines + 1] = string.format(
			"Thank-yous waiting for combat to end: %d %s (%d %s)%s",
			players,
			players == 1 and "player" or "players",
			buffs,
			buffs == 1 and "buff" or "buffs",
			holding and ", held while the after-combat buff check runs" or ""
		)
	end
	if (ns.FLAVOR == "Camelot" or ns.FLAVOR == "Mainline") and ns.IsCombatCatchUpPending then
		local due = "not due"
		-- When combat ends the check skips the fight unless the saved settings are open and your buffs were read before it.
		local canCatchUp = ns.db and (not ns.AreKnownAurasRead or ns.AreKnownAurasRead())
		if InCombatLockdown() and not canCatchUp then
			due = "skipped when combat ends (settings not open or buffs on you not read yet)"
		elseif InCombatLockdown() and ns.IsBuffTrackingReady and not ns.IsBuffTrackingReady() then
			due = "due when combat ends, if the pause after a loading screen is over by then"
		elseif InCombatLockdown() then
			due = "due when combat ends"
		elseif ns.IsCombatCatchUpPending() then
			due = "due on the next buff update that can read auras"
		end
		lines[#lines + 1] = "After-combat buff check: " .. due
		-- The check thanks only buffs missing from this list, so with none read it skips every buff from the fight.
		if ns.AreKnownAurasRead then
			lines[#lines + 1] = string.format(
				"Buffs on you read before combat: %s",
				ns.AreKnownAurasRead() and "yes" or "NO (buffs that land in combat are never thanked)"
			)
		end
	end
	lines[#lines + 1] = string.format(
		"Sound: Sound_EnableAllSound=%s Sound_MasterVolume=%s",
		tostring(GetCVar("Sound_EnableAllSound")),
		tostring(GetCVar("Sound_MasterVolume"))
	)

	if db then
		local strangers = db.strangers or {}
		lines[#lines + 1] = string.format(
			"Give Thanks: enabled=%s dispels=%s print=%s whisper=%s whisperTexts=%s/%s/%s messageLanguage=%s emotesPicked=%s sound=%s  praiseDelay=%s/%s praiseCooldown=%s minDuration=%s cooldown=%s",
			tostring(strangers.enabled),
			tostring(strangers.dispelsEnabled),
			tostring(strangers.printEnabled),
			tostring(strangers.whisperEnabled),
			-- Each whisper picks one filled box at random; with all three empty, none is sent.
			WhisperLength(strangers.whisperMessage),
			WhisperLength(strangers.whisperMessage2),
			WhisperLength(strangers.whisperMessage3),
			ns.GetMessageLanguage(),
			EmotesPicked(strangers.emotes),
			tostring(strangers.soundEnabled),
			tostring(strangers.praiseDelayEnabled),
			tostring(strangers.praiseDelay),
			tostring(strangers.praiseCooldown),
			tostring(strangers.minBuffDuration),
			SourceCooldownText(strangers.cooldown)
		)
		lines[#lines + 1] = RecentBuffsLine()
		IgnoredBuffLines(lines, ns.GetIgnoredBuffsForScope(ns.LIST_SCOPE_GLOBAL), "All Characters")
		IgnoredBuffLines(lines, ns.GetIgnoredBuffsForScope(ns.db.keys.char), "this character")
	else
		lines[#lines + 1] = "Saved variables not initialized."
	end
	lines[#lines + 1] = EmoteGroupsLine()

	lines[#lines + 1] = ""
	lines[#lines + 1] = "Thanks cooldowns:"
	if ns.GetPraiseCooldownState then
		lines[#lines + 1] =
			string.format("  Overall thanks cooldown active: %s", tostring(ns.GetPraiseCooldownState(nil)))
	end
	lines[#lines + 1] = "  " .. CurrentTargetLine()

	-- Read only: the macros are looked up by name, never created or deleted here.
	lines[#lines + 1] = ""
	lines[#lines + 1] = "Thank You buttons:"
	if db then
		lines[#lines + 1] = string.format(
			"  Account macros: %s / %d (TFTB creates a macro only while the list is under the cap, and never in combat)",
			tostring(GetNumMacros()),
			ns.Data.MAX_GLOBAL_MACROS
		)
		for index, button in ipairs(ns.Data.THANK_YOU_BUTTONS) do
			local config = db[button.profileKey] or {}
			local whisper = WhisperLength(config.message)
			local emote
			if button.singleEmote then
				local token = config.emote
				if token and token ~= "" then
					emote = string.format("emote=%s valid=%s", tostring(token), tostring(ns.IsClientEmote(token)))
				else
					emote = "emote=none"
				end
			else
				emote = "emotesPicked=" .. EmotesPicked(config.emotes)
			end
			-- A macro the player edited no longer runs the command, so the button does nothing.
			local macroIndex = GetMacroIndexByName(button.macroName) or 0
			local macro = "missing"
			if macroIndex == 0 and config.createMacro and GetNumMacros() >= ns.Data.MAX_GLOBAL_MACROS then
				macro = "missing (macro list FULL)"
			elseif macroIndex > 0 then
				local _, _, body = _G.GetMacroInfo(macroIndex)
				macro = (body and body:gsub("%s+$", "") == button.command) and "runs command" or "BODY EDITED"
			end
			-- A picked icon this client's list lacks falls back to the default, since profiles travel between flavors.
			local icon = ns.GetThankYouIcon and ns.GetThankYouIcon(config)
			local iconText = tostring(icon)
			if config.macroIcon ~= nil and config.macroIcon ~= icon then
				iconText = iconText .. string.format(" (picked %s NOT ON CLIENT)", tostring(config.macroIcon))
			end
			lines[#lines + 1] = string.format(
				"  %s (%s): command=%s createMacro=%s macro=%s icon=%s whisper=%s %s",
				button.command,
				button.macroName,
				SlashCmdList["TFTB_THANKYOU" .. index] and "registered" or "MISSING",
				tostring(config.createMacro),
				macro,
				iconText,
				whisper,
				emote
			)
		end
	else
		lines[#lines + 1] = "  Saved variables not initialized."
	end

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Wave to Friends Context
--------------------------------------------------------------------------------

local function SortedKeys(set)
	local keys = {}
	for key in pairs(set) do
		keys[#keys + 1] = key
	end
	table.sort(keys)
	return keys
end

-- A value that may be secret on WoW Forever or Retail, as true or false, never tested while secret.
local function PlainFlag(value)
	if not ns.IsPlain(value) then
		return "<secret>"
	end
	return tostring(value and true or false)
end

-- The mouse-focus read ns.IsMouseOverWorld chose at load, found the way Features/Utilities.lua finds it.
local function MouseFocusRead()
	if GetMouseFoci then
		return "GetMouseFoci"
	elseif GetMouseFocus then
		return "GetMouseFocus"
	end
	return "none (every mouseover counts as the world)"
end

local function WaveCooldownText(seconds)
	if seconds == 0 then
		return "once per session"
	end
	return tostring(seconds) .. " seconds"
end

-- A Custom List entry's emote: None waves at nobody, and a token this client lacks plays nothing.
local function CustomEmoteText(token)
	if token == nil or token == "" then
		return "None (never waved at)"
	end
	return string.format("%s valid=%s", tostring(token), tostring(ns.IsClientEmote(token)))
end

--[[
    The Custom List keys a unit's name reads as, short then full, built through
    ns.NormalizeWaveName from the name calls Wave to Friends makes: Name and
    Name-Realm on a realm client, First and First Last on WoW Forever, whose
    surname comes from UnitNameUnmodified, else UnitName. nil when the name
    can't be read.
]]
local function WaveNameKeys(unit)
	if ns.FLAVOR == "Camelot" then
		local name, surname
		for _, getName in ipairs(UnitNameUnmodified and { UnitNameUnmodified, UnitName } or { UnitName }) do
			local first, second = getName(unit)
			if ns.IsPlain(first) and ns.IsPlain(second) and first then
				name = name or first
				if not surname and second and second ~= "" then
					surname = second
				end
			end
		end
		if not name then
			return nil
		end
		local full =
			ns.NormalizeWaveName((surname and not name:find(" ", 1, true)) and (name .. " " .. surname) or name)
		return full and full:match("^([^ ]+)"), full
	end
	local name, realm = UnitName(unit)
	if not (ns.IsPlain(name) and ns.IsPlain(realm) and name) then
		return nil
	end
	if not realm or realm == "" then
		realm = GetNormalizedRealmName and GetNormalizedRealmName()
	end
	return ns.NormalizeWaveName(name), realm and ns.NormalizeWaveName(name .. "-" .. realm)
end

--[[
    How Wave to Friends reads the current target, as it reads a mouseover:
    whether it is a player outside your group, then each list in the order
    the feature checks them (Custom List, Friends, Guilds), and which one would
    greet them, plus whether they were waved at within the cooldown.
]]
local function WaveTargetLines(lines, settings)
	local unit = "target"
	if not UnitExists(unit) then
		lines[#lines + 1] = "Current target: none (target someone who wasn't waved at, then run this again)"
		return
	end
	if ns.IsUnitIdentitySecret(unit) then
		lines[#lines + 1] = "Current target: identity secret (Wave to Friends skips them)"
		return
	end
	local inParty, inRaid = UnitInParty(unit), UnitInRaid(unit)
	local inGroup = "<secret>"
	if ns.IsPlain(inParty) and ns.IsPlain(inRaid) then
		inGroup = tostring((inParty or inRaid) and true or false)
	end
	lines[#lines + 1] = string.format(
		"Current target: player=%s self=%s inGroup=%s (only players outside your party or raid are waved at)",
		PlainFlag(UnitIsPlayer(unit)),
		PlainFlag(UnitIsUnit(unit, "player")),
		inGroup
	)

	local short, full = WaveNameKeys(unit)
	local entry = (full and (settings.players or {})[full]) or (short and (settings.players or {})[short])
	local customText = "no entry"
	if not short and not full then
		customText = "name unreadable"
	elseif type(entry) == "table" then
		customText = "entry, emote=" .. CustomEmoteText(entry.emote)
	end
	lines[#lines + 1] =
		string.format("  Custom List: %s (read as %s / %s)", customText, tostring(short), tostring(full))

	local guid = UnitGUID(unit)
	-- A player waved at within the cooldown is skipped until it runs out; a /reload clears it.
	local cooldownText = "<no GUID>"
	if guid and ns.IsPlain(guid) and ns.IsWaveOnCooldown then
		cooldownText = tostring(ns.IsWaveOnCooldown(guid))
	end
	lines[#lines + 1] = "  Waved at them within the cooldown: " .. cooldownText
	local isFriend, isBnetFriend = false, false
	local friendText, bnetText = "<no GUID>", "<no GUID>"
	if guid and ns.IsPlain(guid) then
		local friend = C_FriendList.IsFriend(guid)
		friendText = PlainFlag(friend)
		isFriend = ns.IsPlain(friend) and friend and true or false
		local info = C_BattleNet.GetAccountInfoByGUID(guid)
		local bnet = type(info) == "table" and info.isFriend
		bnetText = PlainFlag(bnet)
		isBnetFriend = ns.IsPlain(bnet) and bnet and true or false
	end
	lines[#lines + 1] = string.format("  Friends: friend=%s battleNetFriend=%s", friendText, bnetText)

	local guildName = GetGuildInfo(unit)
	local guildListed, sameGuild = false, false
	local guildText = "none"
	if not ns.IsPlain(guildName) then
		guildText = "<secret>"
	elseif guildName and guildName ~= "" then
		local key = ns.NormalizeGuildName(guildName)
		guildListed = key ~= nil and settings.guilds ~= nil and settings.guilds[key] ~= nil
		local myGuild = GetGuildInfo("player")
		sameGuild = ns.IsPlain(myGuild) and myGuild ~= nil and myGuild == guildName
		guildText = string.format("<%s> listed=%s yourGuild=%s", guildName, tostring(guildListed), tostring(sameGuild))
	end
	lines[#lines + 1] = "  Guild: " .. guildText

	-- First match wins, as in the feature: a Custom List entry set to None stops the lists below it.
	local greeting = "nobody"
	if settings.customEnabled and type(entry) == "table" then
		greeting = (entry.emote and entry.emote ~= "") and ("Custom List (" .. tostring(entry.emote) .. ")")
			or "Custom List, set to None: never waved at"
	elseif settings.friendsEnabled and (isFriend or (settings.bnetFriends and isBnetFriend)) then
		greeting = "Friends"
		if #ns.GetPickableEmotes(settings.friendEmotes) == 0 then
			greeting = greeting .. " (NO EMOTE this client can play is picked)"
		end
	elseif guildListed or (settings.myGuildEnabled and sameGuild) then
		greeting = "Guilds"
		if #ns.GetPickableEmotes(settings.guildEmotes) == 0 then
			greeting = greeting .. " (NO EMOTE this client can play is picked)"
		end
	end
	lines[#lines + 1] = "  Would greet them through: " .. greeting
end

--[[
    The state behind a "my friend walked past and nothing happened" report:
    every gate the mouseover handler checks before it looks at who you moused
    over (the switch, the resting rule, the emote blockers, the mouse-focus read), the
    cooldown, each list with its switch, entries and picked emotes, and how
    the current target reads to the feature.
]]
function ns:BuildWaveContextReport()
	local lines = { GetClientHeader(), "" }
	local settings = ns.db and ns.db.profile.wave
	if not settings then
		lines[#lines + 1] = "Saved variables not initialized."
		return table.concat(lines, "\n")
	end

	lines[#lines + 1] = string.format(
		"Wave to Friends: enabled=%s restingOnly=%s resting=%s emotesHeldBack=%s cooldown=%s",
		tostring(settings.enabled),
		tostring(settings.restingOnly),
		tostring(IsResting() and true or false),
		tostring(ns.GetEmoteBlocker() or "no"),
		WaveCooldownText(settings.cooldown)
	)
	lines[#lines + 1] = string.format(
		"Mouse focus read: %s (a wave fires only with the mouse on the 3D world, never on a unit frame or nameplate)",
		MouseFocusRead()
	)
	if ns.FLAVOR == "Camelot" then
		lines[#lines + 1] = "Names read as: First Last (WoW Forever has no realms)"
	else
		lines[#lines + 1] = string.format(
			"Names read as: Name-Realm, your realm %s",
			tostring(GetNormalizedRealmName and GetNormalizedRealmName())
		)
	end

	lines[#lines + 1] = ""
	local players = type(settings.players) == "table" and settings.players or {}
	local playerKeys = SortedKeys(players)
	lines[#lines + 1] = string.format(
		"Custom List: enabled=%s entries=%d (checked first)",
		tostring(settings.customEnabled),
		#playerKeys
	)
	for _, key in ipairs(playerKeys) do
		local entry = players[key]
		lines[#lines + 1] = string.format(
			"  %s (key %s): emote=%s",
			tostring(type(entry) == "table" and entry.name or "?"),
			key,
			CustomEmoteText(type(entry) == "table" and entry.emote or nil)
		)
	end
	lines[#lines + 1] = string.format(
		"Friends: enabled=%s battleNet=%s emotesPicked=%s",
		tostring(settings.friendsEnabled),
		tostring(settings.bnetFriends),
		EmotesPicked(settings.friendEmotes)
	)
	local guilds = type(settings.guilds) == "table" and settings.guilds or {}
	local guildKeys = SortedKeys(guilds)
	local myGuild = GetGuildInfo("player")
	lines[#lines + 1] = string.format(
		"Guilds: myGuild=%s yourGuild=%s listed=%d emotesPicked=%s",
		tostring(settings.myGuildEnabled),
		(ns.IsPlain(myGuild) and myGuild) and ("<" .. myGuild .. ">") or "none",
		#guildKeys,
		EmotesPicked(settings.guildEmotes)
	)
	for _, key in ipairs(guildKeys) do
		lines[#lines + 1] = string.format("  <%s> (key %s)", tostring(guilds[key]), key)
	end

	lines[#lines + 1] = ""
	WaveTargetLines(lines, settings)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Good News Context
--------------------------------------------------------------------------------

-- Absent where the client lacks it; the API Endpoints rows say which.
local IsPlayerSpell = _G.IsPlayerSpell

--[[
    A Good News row's name as the Tracked Abilities panel labels it: its
    labelItem or first item, else its first spell. An item the client hasn't
    loaded yet reads as its spell, as on the panel.
]]
local function GoodNewsRowName(info)
	local itemId = info.row.labelItem or info.itemIds[1]
	local name = itemId and C_Item.GetItemNameByID(itemId)
	return name or C_Spell.GetSpellName(info.spellIds[1]) or tostring(info.spellIds[1])
end

--[[
    One line per row this client can cast: ticked or not, its class (Items for
    a row with none), how it confirms the cast, and its cast ids. A row of
    your class also lists which of those ids you know: knowing the ability under none
    of them means your rank's cast id is missing from the data, so your cast is
    never matched. An item row says how many of its items the client has
    loaded; one not loaded yet is named by its spell in the whisper.
]]
local function GoodNewsRowLines(lines, rows)
	local _, playerClass = UnitClass("player")
	for _, info in ipairs(rows) do
		local row = info.row
		local detail
		if row.class and row.class ~= playerClass then
			detail = "(not your class)"
		elseif row.class then
			local known = {}
			for _, spellId in ipairs(info.spellIds) do
				if IsPlayerSpell and IsPlayerSpell(spellId) then
					known[#known + 1] = tostring(spellId)
				end
			end
			detail = string.format(
				"known=%s",
				not IsPlayerSpell and "unreadable" or (#known > 0 and table.concat(known, ",") or "none")
			)
		else
			local loaded = 0
			for _, itemId in ipairs(info.itemIds) do
				if C_Item.GetItemNameByID(itemId) then
					loaded = loaded + 1
				end
			end
			detail = string.format("itemsLoaded=%d/%d", loaded, #info.itemIds)
		end
		lines[#lines + 1] = string.format(
			"  [%s] %s (%s, %s%s): casts=%s %s",
			ns.IsGoodNewsWatched(info.watchedIds[1]) and "ticked" or "UNTICKED",
			GoodNewsRowName(info),
			row.class or "Items",
			tostring(row.detect),
			row.noDuration and ", no duration" or "",
			table.concat(info.spellIds, ","),
			detail
		)
	end
end

--[[
    How Good News reads the current target as a cast's recipient, the checks
    OnUnitSpellcastSent makes in order: identity readable (WoW Forever hides
    it in combat), a player and not you, a readable name, and, under the
    group-only scope, in your party or raid.
]]
local function GoodNewsTargetLine(scope)
	local unit = "target"
	if not UnitExists(unit) then
		return "Current target: none (target the player you cast on, then run this again)"
	end
	if ns.IsUnitIdentitySecret(unit) then
		return "Current target: identity secret (Good News sends nothing to them)"
	end
	local guid = UnitGUID(unit)
	local isPlayer = ns.IsPlain(guid) and guid ~= nil and guid:sub(1, 7) == "Player-"
	local isSelf = isPlayer and ns.UnitHasGUID("player", guid)
	local name = GetUnitName(unit, true)
	local nameReadable = ns.IsPlain(name) and name ~= nil and name ~= ""
	local inParty, inRaid = UnitInParty(unit), UnitInRaid(unit)
	local inGroup = (ns.IsPlain(inParty) and inParty and true) or (ns.IsPlain(inRaid) and inRaid ~= nil) or false
	local verdict = "yes"
	if not isPlayer then
		verdict = "no, not a player"
	elseif isSelf then
		verdict = "no, that's you"
	elseif not nameReadable then
		verdict = "no, name unreadable"
	elseif scope ~= "ALWAYS" and not inGroup then
		verdict = "no, outside your group"
	end
	return string.format(
		"Current target: player=%s self=%s nameReadable=%s inGroup=%s  Would be whispered: %s",
		tostring(isPlayer),
		tostring(isSelf),
		tostring(nameReadable),
		tostring(inGroup),
		verdict
	)
end

--[[
    The state behind a "my Good News whisper never went out" report: the
    switch, who it whispers and the text it sends, whether the post-loading-
    screen pause it shares with Give Thanks is over, what WoW Forever is hiding
    right now, whether the game is holding add-on chat back, your pet (whose
    casts count too), whether this flavor's abilities file loaded, every row
    this client can cast, and how the current target reads as a recipient.
    Repeat whispers within a few seconds of each other are held back in the
    feature's memory and not shown here.
]]
function ns:BuildGoodNewsContextReport()
	local lines = { GetClientHeader(), "" }
	local settings = ns.db and ns.db.profile.goodNews
	if not settings then
		lines[#lines + 1] = "Saved variables not initialized."
		return table.concat(lines, "\n")
	end
	-- The WoW Forever and Retail TOCs leave Good-News.lua out, though Buff Back still loads its abilities.
	if not ns.ClaimGoodNewsResurrect then
		lines[#lines + 1] = "Good News is not loaded on this client."
		return table.concat(lines, "\n")
	end

	lines[#lines + 1] = string.format(
		"Good News: enabled=%s scope=%s whisperText=%s messageLanguage=%s",
		tostring(settings.enabled),
		tostring(settings.scope),
		WhisperLength(settings.whisperMessage),
		ns.GetMessageLanguage()
	)
	lines[#lines + 1] = string.format(
		"Ready (past the post-loading-screen pause): %s  InCombat=%s  Grouped: party=%s raid=%s",
		tostring(ns.IsBuffTrackingReady and ns.IsBuffTrackingReady()),
		tostring(InCombatLockdown() and true or false),
		tostring(IsInGroup() and true or false),
		tostring(IsInRaid() and true or false)
	)
	lines[#lines + 1] =
		string.format("Auras secret now: %s (the whisper then leaves out the duration)", tostring(ns.AreAurasSecret()))
	lines[#lines + 1] =
		string.format("Add-on chat held back now: %s (a whisper due then is dropped)", ChatLockdownText())
	lines[#lines + 1] =
		string.format("Pet: %s (its casts count as yours)", UnitExists("pet") and PlainText(UnitName("pet")) or "none")

	local rows = ns.GetGoodNewsRows()
	local ticked = 0
	for _, info in ipairs(rows) do
		if ns.IsGoodNewsWatched(info.watchedIds[1]) then
			ticked = ticked + 1
		end
	end
	lines[#lines + 1] = ""
	-- Every row is dropped when this flavor's abilities file never loaded, so nothing can be tracked.
	lines[#lines + 1] = string.format(
		"Abilities data (%s/Good-News-Abilities-%s.lua): %s",
		tostring(ns.DATA_FOLDER),
		tostring(ns.DATA_FOLDER),
		type(ns.GOOD_NEWS_ABILITIES) == "table" and "loaded" or "MISSING"
	)
	lines[#lines + 1] = string.format(
		"Tracked abilities: %d rows this client can cast, %d ticked (%d data rows dropped as not on this client)",
		#rows,
		ticked,
		#(ns.GOOD_NEWS_ABILITIES or {}) - #rows
	)
	GoodNewsRowLines(lines, rows)

	lines[#lines + 1] = ""
	lines[#lines + 1] = GoodNewsTargetLine(settings.scope)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Drive-By Buffs Macro Context
--------------------------------------------------------------------------------

-- A macro body as copyable text: pipes escaped, line breaks shown as " // ".
local function MacroText(body)
	return (tostring(body):gsub("|", "||"):gsub("\r?\n", " // "))
end

--[[
    The state behind a "my Drive-By Buffs macro is missing / casts nothing / aims
    at the wrong player / casts the wrong rank" report: the switch, combat
    (which holds a macro edit back until it ends), the buffs on offer (this
    class's RETURN_BUFF_SPELLS and its Good News rows that leave a buff, those
    this character knows), the buff this character picked and the one the
    macro casts (the first on offer while the pick isn't), who it aims at and
    the level their buff was read at, the rank picked for that level, the
    account macro slots, and the macro as the game holds it, checked against
    what it should say. Read only: the macro is looked up by name, never
    created, edited or deleted here, and the pick is never saved.
]]
function ns:BuildBuffBackContextReport()
	local lines = { GetClientHeader(), "" }
	local settings = ns.db and ns.db.profile.buffBack
	if not settings then
		lines[#lines + 1] = "Saved variables not initialized."
		return table.concat(lines, "\n")
	end
	if not ns.GetBuffBackChoices then
		lines[#lines + 1] = "The Drive-By Buffs macro is not loaded on this client."
		return table.concat(lines, "\n")
	end

	local _, class = UnitClass("player")
	lines[#lines + 1] = string.format(
		"Drive-By Buffs: enabled=%s  Class: %s  InCombat=%s (a macro edit waits for combat to end)",
		tostring(settings.enabled),
		tostring(class),
		tostring(InCombatLockdown() and true or false)
	)
	-- Praise names the target as each stranger's buff is read, so buff tracking has to be running.
	lines[#lines + 1] = string.format(
		"Buff tracking ready (past the post-loading-screen pause): %s",
		tostring(ns.IsBuffTrackingReady and ns.IsBuffTrackingReady())
	)
	lines[#lines + 1] = string.format(
		"Drive-By Buffs spells (%s/Game-IDs-%s.lua): %s",
		tostring(ns.DATA_FOLDER),
		tostring(ns.DATA_FOLDER),
		type(ns.RETURN_BUFF_SPELLS) == "table"
				and string.format("loaded, %d buffs for this class", #(ns.RETURN_BUFF_SPELLS[class] or {}))
			or "MISSING"
	)
	lines[#lines + 1] = string.format(
		"Abilities data (%s/Good-News-Abilities-%s.lua): %s",
		tostring(ns.DATA_FOLDER),
		tostring(ns.DATA_FOLDER),
		type(ns.GOOD_NEWS_ABILITIES) == "table" and "loaded" or "MISSING"
	)

	local values, sorting = ns.GetBuffBackChoices()
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format("Buffs on offer to this character: %d", #sorting)
	for _, spellId in ipairs(sorting) do
		lines[#lines + 1] = string.format(
			"  %d %s ticked=%s situational=%s",
			spellId,
			tostring(C_Spell.GetSpellName(spellId)),
			tostring(ns.IsReturnFavorBuffOffered(spellId)),
			tostring(ns.IsBuffSituational(spellId))
		)
	end
	if #sorting == 0 then
		lines[#lines + 1] = "  none, so the macro is left as the last character with a buff wrote it"
	end
	local picked = ns.db.char.buffBackSpell
	local pickedText = "none"
	if picked then
		pickedText = string.format(
			"%s %s onOffer=%s",
			tostring(picked),
			tostring(C_Spell.GetSpellName(picked) or "NOT ON CLIENT"),
			tostring(values[picked] ~= nil)
		)
	end
	lines[#lines + 1] = "Picked buff for the last buffer: " .. pickedText
	-- A pick no longer ticked gives way to a fresh pick for their class and level, as the macro builds it.
	local casting = ns.GetBuffBackPick()
	local castText
	if casting then
		local rankId, rankText = ns.GetBuffBackRank(casting)
		local name = C_Spell.GetSpellName(casting)
		castText = rankText and (name .. "(" .. rankText .. ")") or name
		lines[#lines + 1] = string.format(
			"Macro casts: %s (spell %s, %s)",
			tostring(castText),
			tostring(rankId),
			rankText and "a lower rank for the target's level" or "your highest rank"
		)
	else
		lines[#lines + 1] = "Macro casts: nothing"
	end
	lines[#lines + 1] = string.format(
		"Spell ranks on this client: %s  Level-learned read: %s",
		tostring((ns.EXPANSION or 1) <= 3),
		C_Spell.GetSpellLevelLearned and "yes" or "MISSING (always your highest rank)"
	)

	-- The last buffer stays aimed at only for Drive-By Buffs' keep time after their buff, this session.
	local target = ns.GetBuffBackTarget()
	local level = ns.GetBuffBackTargetLevel()
	lines[#lines + 1] = string.format(
		"Last buffer: %s  Level: %s  Class: %s",
		target and PlainText(target)
			or string.format(
				"none in the last %s seconds (the macro casts on your own target)",
				tostring(ns.db.profile.returnFavor and ns.db.profile.returnFavor.seconds)
			),
		target and (level and tostring(level) or "unseen (your highest rank goes out)") or "-",
		target and tostring(ns.GetBuffBackTargetClass() or "unseen") or "-"
	)
	local expected, aim = nil, nil
	if ns.GetBuffBackExpectedMacro then
		expected, aim = ns.GetBuffBackExpectedMacro()
	end
	local aimText = {
		buffer = "the last buffer, targeted by name",
		target = "your own target",
		done = "nobody: your target has every buff that suits them, so the macro stops",
	}
	lines[#lines + 1] = "Aims at now: " .. (aim and aimText[aim] or tostring(aim))

	lines[#lines + 1] = ""
	local accountMacros = GetNumMacros()
	lines[#lines + 1] = string.format(
		"Account macros: %s / %d  Held back by full macro slots: %s",
		tostring(accountMacros),
		ns.Data.MAX_GLOBAL_MACROS,
		tostring(ns.IsBuffBackBlockedByMacroCap())
	)
	local index = GetMacroIndexByName(ns.Data.BUFF_BACK_MACRO) or 0
	if index == 0 then
		lines[#lines + 1] = string.format("Macro (%s): missing", ns.Data.BUFF_BACK_MACRO)
	elseif index > ns.Data.MAX_GLOBAL_MACROS then
		lines[#lines + 1] = string.format(
			"Macro (%s): a per-character copy (index %d), deleted the next time the macro updates",
			ns.Data.BUFF_BACK_MACRO,
			index
		)
	else
		local body = GetMacroBody(index) or ""
		-- Matched against the body the feature would write now, the same test it rewrites the macro on.
		lines[#lines + 1] = string.format(
			"Macro (%s): present  upToDate=%s",
			ns.Data.BUFF_BACK_MACRO,
			expected and tostring(body == expected) or "nothing to cast"
		)
		lines[#lines + 1] = "  " .. MacroText(body)
		if expected and body ~= expected then
			lines[#lines + 1] = "  Should read: " .. MacroText(expected)
		end
	end

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Drive-By Buffs Context
--------------------------------------------------------------------------------

-- The offered buffs a player of this class and level still lacks, as the window builds its icons.
local function MissingBuffs(offered, class, level, isGiven)
	local names = {}
	for _, spellId in ipairs(ns.OrderBuffsForClass(offered, class)) do
		if ns.BuffSuitsClass(spellId, class) and ns.CanTakeBuff(spellId, level) and not isGiven(spellId) then
			names[#names + 1] = tostring(C_Spell.GetSpellName(spellId) or spellId)
		end
	end
	return #names > 0 and table.concat(names, ", ") or "none"
end

-- A value read for a unit, as true or false, or <secret> where the game hides it.
local function UnitFlag(read, ...)
	return PlainFlag(read(...))
end

--[[
    The state behind a "the Drive-By Buffs window never shows / left someone
    out" report: Drive-By Buffs' switch, the window's own and its keep time,
    whether its close button hid it until the next login or /reload, whether
    it is on screen now, whether Good to Go's Buff Duty is
    listing the same strangers (the window then steps aside), combat (it hides
    in combat), the buffs on offer, where it sits, whether its Put Drive-By
    Buffs on Your Bars row still shows, each stranger it holds with what they still lack,
    and how your current target reads. A stranger is held only while the
    switch is on, so one who buffed you while it was off is never listed.
    Read only: the list is read as it stands, never pruned or redrawn here.
]]
function ns:BuildReturnFavorContextReport()
	local lines = { GetClientHeader(), "" }
	local settings = ns.db and ns.db.profile.returnFavor
	if not settings then
		lines[#lines + 1] = "Saved variables not initialized."
		return table.concat(lines, "\n")
	end
	if not (ns.IsReturnFavorWindowOn and ns.GetReturnFavorStrangers) then
		lines[#lines + 1] = "Drive-By Buffs is not loaded on this client."
		return table.concat(lines, "\n")
	end

	lines[#lines + 1] = string.format(
		"Drive-By Buffs: switch=%s  Window: switch=%s closedUntilReload=%s keepSeconds=%s  Good to Go loaded=%s listingTheseStrangers=%s  Window may show=%s  On screen now=%s",
		tostring(ns.IsFeatureOn("buffBack")),
		tostring(settings.windowEnabled),
		tostring(ns.IsReturnFavorWindowClosed()),
		tostring(settings.seconds),
		tostring(ns.IsGoodToGoLoaded()),
		tostring(ns.IsGoodToGoListingFavors()),
		tostring(ns.IsReturnFavorWindowOn()),
		tostring(ns.IsReturnFavorWindowShown())
	)
	lines[#lines + 1] = string.format(
		"InCombat=%s (the window hides in combat)  Buff tracking ready (past the post-loading-screen pause): %s",
		tostring(InCombatLockdown() and true or false),
		tostring(ns.IsBuffTrackingReady and ns.IsBuffTrackingReady())
	)
	local point = settings.point
	lines[#lines + 1] = string.format(
		"Position (top-right corner): %s  Put Drive-By Buffs on Your Bars row shown: %s (Show Macro Reminder=%s, macro on a bar=%s)",
		type(point) == "table" and string.format("%s, %s", tostring(point[1]), tostring(point[2]))
			or "default, left of center",
		tostring(ns.ShowsReturnBuffMacroRow()),
		tostring(settings.macroReminder),
		tostring(ns.IsReturnBuffMacroOnBars())
	)

	local offered = ns.GetReturnFavorBuffs()
	local names = {}
	for _, spellId in ipairs(offered) do
		names[#names + 1] = tostring(C_Spell.GetSpellName(spellId) or spellId)
	end
	lines[#lines + 1] = string.format(
		"Buffs to Offer: %d%s",
		#offered,
		#offered > 0 and (" (" .. table.concat(names, ", ") .. ")") or " (none ticked or known, so nobody is listed)"
	)

	lines[#lines + 1] = ""
	local now = GetTime()
	local guids = SortedKeys(ns.GetReturnFavorStrangers())
	lines[#lines + 1] = string.format("Strangers held: %d of at most %d", #guids, ns.Data.RETURN_FAVOR_MAX)
	for _, guid in ipairs(guids) do
		local favor = ns.GetReturnFavorStrangers()[guid]
		local age = now - favor.at
		local unit = ns.GetUnitByGUID(guid)
		lines[#lines + 1] = string.format(
			"  %s class=%s level=%s buffedAgo=%ds%s inReach=%s missing=%s",
			tostring(favor.short),
			tostring(favor.class or "unseen"),
			tostring(favor.level or "unseen"),
			math.floor(age),
			age > settings.seconds and " (EXPIRED, dropped at the next redraw)" or "",
			tostring(unit ~= nil),
			MissingBuffs(offered, favor.class, favor.level, function(spellId)
				return favor.given[spellId] or (unit ~= nil and ns.UnitHasBuff(unit, spellId))
			end)
		)
	end

	-- Listed first whether or not they buffed you: a friendly player you can help who is missing a buff.
	lines[#lines + 1] = ""
	if not UnitExists("target") then
		lines[#lines + 1] = "Current target: none"
	else
		local _, class = UnitClass("target")
		class = ns.IsPlain(class) and class or nil
		local level = UnitLevel("target")
		level = ns.IsPlain(level) and level and level > 0 and level or nil
		lines[#lines + 1] = string.format(
			"Current target: player=%s connected=%s dead=%s self=%s canAssist=%s class=%s level=%s missing=%s",
			UnitFlag(UnitIsPlayer, "target"),
			UnitFlag(UnitIsConnected, "target"),
			UnitFlag(UnitIsDeadOrGhost, "target"),
			UnitFlag(UnitIsUnit, "target", "player"),
			UnitFlag(UnitCanAssist, "player", "target"),
			tostring(class or "unseen"),
			tostring(level or "unseen"),
			MissingBuffs(offered, class, level, function(spellId)
				return ns.UnitHasBuff("target", spellId)
			end)
		)
	end

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Emote Extract
--------------------------------------------------------------------------------

--[[
    Every emote this client can perform, as a tab-separated table. The catalog
    is read from the running client's own globals, so running this on another
    flavor extracts that build's list with no code change. The voice column
    comes from the client's speech list, the only place an add-on can see it,
    and the group column is the one this flavor's Emote-Groups file gives it,
    read through ns.GetEmoteGroup as the Give Thanks panel reads it.
]]
function ns:BuildEmoteReport()
	local catalog = ns.GetEmoteCatalog()
	local lines = { GetClientHeader(), "" }
	lines[#lines + 1] = string.format("%d emotes", #catalog)
	lines[#lines + 1] = ""
	lines[#lines + 1] = "index\ttoken\tcommands\tvoice\tgroup"
	for _, emote in ipairs(catalog) do
		lines[#lines + 1] = string.format(
			"%d\t%s\t%s\t%s\t%s",
			emote.index,
			emote.token,
			emote.aliases,
			emote.voice and "voice" or "",
			ns.GetEmoteGroup(emote.token)
		)
	end
	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Buff Probes
--------------------------------------------------------------------------------

--[[
    The "why wasn't I thanked for that buff" case. COMBAT_LOG_EVENT_UNFILTERED
    is excluded from the log as a firehose, so the buff engine calls this for
    each SPELL_AURA_APPLIED or SPELL_AURA_REFRESH that lands on you while
    logging is on, before any of its own filtering, and it records in full
    (labeled AURA): spell id and name, source, the decoded type, reaction and
    affiliation flags, and the buff's duration as Give Thanks reads it. A
    stranger's buff reads friendly=true aff=OUTSIDER from a player; one that
    does and still went unthanked reached the add-on, and the issue is
    downstream: duration=nil (the buff wasn't found on you), a duration under
    the minimum, a switch, an ignored buff or a cooldown, the last four on Buff
    Reactions Context. Your own buffs log too, and are never thanked.
]]
function ns:LogAuraApplied(spellID, sourceName, sourceFlags)
	local flags = sourceFlags or 0
	local affiliation = (bit.band(flags, COMBATLOG_OBJECT_AFFILIATION_MINE) > 0 and "MINE")
		or (bit.band(flags, COMBATLOG_OBJECT_AFFILIATION_PARTY) > 0 and "PARTY")
		or (bit.band(flags, COMBATLOG_OBJECT_AFFILIATION_RAID) > 0 and "RAID")
		or (bit.band(flags, COMBATLOG_OBJECT_AFFILIATION_OUTSIDER) > 0 and "OUTSIDER")
		or "?"
	ns:LogEventNow(
		"COMBAT_LOG_EVENT_UNFILTERED",
		"AURA",
		spellID,
		C_Spell.GetSpellName(spellID) or "?",
		sourceName,
		string.format(
			"player=%s friendly=%s aff=%s duration=%s",
			tostring(bit.band(flags, COMBATLOG_OBJECT_TYPE_PLAYER) > 0),
			tostring(bit.band(flags, COMBATLOG_OBJECT_REACTION_FRIENDLY) > 0),
			affiliation,
			tostring(ns.GetBuffDuration("player", spellID))
		)
	)
end

--[[
    Who cast an aura on you, read the way Buff-Tracking.lua finds its caster:
    the aura's sourceUnit, or with none (a stranger out of nameplate range) the
    caster's GUID from C_UnitAuras.GetAuraCasterGUID. Reports the GUID's type
    (Player, Pet, Creature, ...), self when it is you, and, where the aura names
    a unit, whether that unit is in your group and friendly. Give Thanks credits
    only a friendly Player outside your group, so a read aura that went
    unthanked with anything else here stopped at that check. unresolved means
    no caster could be read, which Give Thanks skips too. A secret value is
    never tested.
]]
local function AuraCasterText(aura)
	local unit = aura.sourceUnit
	if not ns.IsPlain(unit) then
		return "caster=<secret>"
	end
	local guid
	if unit then
		guid = UnitGUID(unit)
	else
		local instanceID = aura.auraInstanceID
		if ns.IsPlain(instanceID) and instanceID then
			local ok, casterGUID = pcall(C_UnitAuras.GetAuraCasterGUID, "player", instanceID)
			if ok then
				guid = casterGUID
			end
		end
	end
	if not ns.IsPlain(guid) then
		return "caster=<secret>"
	end
	if not guid then
		return "caster=unresolved"
	end
	local text = "caster=" .. tostring(guid:match("^(%a+)%-") or "?")
	if guid == UnitGUID("player") then
		text = text .. " self"
	end
	if unit then
		local inParty, inRaid = UnitInParty(unit), UnitInRaid(unit)
		local inGroup = "<secret>"
		if ns.IsPlain(inParty) and ns.IsPlain(inRaid) then
			inGroup = tostring((inParty or inRaid) and true or false)
		end
		text = text .. string.format(" inGroup=%s friend=%s", inGroup, PlainFlag(UnitIsFriend("player", unit)))
	end
	return text
end

--[[
    WoW Forever and Retail's version of the case above: UNIT_AURA is excluded from the log
    because its update table can't be written as text, so the buff engine calls
    this for each helpful aura added to you (or one whose helpfulness is
    secret), and once for a full update, while logging is on. verdict is the
    first gate that stops the update -- not ready, no db, in combat, auras
    secret, full update -- or read when the aura goes on to be classified. A
    buff stopped in combat is read again once combat ends, which this doesn't
    log.
    verdict read means the buff reached the add-on and the issue is
    downstream, so a read aura also carries who cast it (AuraCasterText) and
    its duration as Give Thanks reads it (nil when it isn't found on you). A
    secret value is never tested here: ns:LogEventNow writes it as <secret>,
    and the name, caster and duration reads are skipped.
]]
function ns:LogAuraUpdate(verdict, aura)
	if not ns.IsPlain(aura) then
		ns:LogEventNow("UNIT_AURA", "ADDED", verdict, aura)
		return
	end
	if aura == nil then
		ns:LogEventNow("UNIT_AURA", "FULL", verdict)
		return
	end
	local spellID = aura.spellId
	local name, caster, duration
	if verdict == "read" then
		caster = AuraCasterText(aura)
	end
	if ns.IsPlain(spellID) and spellID then
		name = C_Spell.GetSpellName(spellID)
		if verdict == "read" then
			duration = "duration=" .. tostring(ns.GetBuffDuration("player", spellID))
		end
	end
	ns:LogEventNow("UNIT_AURA", "ADDED", verdict, spellID, name or "?", aura.sourceUnit, caster, duration)
end

--[[
    Good News' Jumper Cables case. The jolt logs as UNIT_SPELLCAST_SENT and
    SUCCEEDED, but its whisper waits for the combat log's SPELL_RESURRECT,
    which the COMBAT_LOG_EVENT_UNFILTERED exclusion keeps out of the log. The
    buff engine hands every revive of yours to ns.ClaimGoodNewsResurrect, so
    that hand-off is wrapped here to record it first (labeled RESURRECT): the
    spell and the GUID of who got up. A jolt that SUCCEEDED with no RESURRECT
    after it revived nobody, so no whisper was due. Never called on WoW
    Forever or Retail, which have no combat log.
]]
local ClaimGoodNewsResurrect = ns.ClaimGoodNewsResurrect
if ClaimGoodNewsResurrect then
	function ns.ClaimGoodNewsResurrect(destGUID, spellID)
		if ns.diagnostics.logging then
			ns:LogEventNow(
				"COMBAT_LOG_EVENT_UNFILTERED",
				"RESURRECT",
				spellID,
				C_Spell.GetSpellName(spellID) or "?",
				destGUID
			)
		end
		return ClaimGoodNewsResurrect(destGUID, spellID)
	end
end

--------------------------------------------------------------------------------
-- Event Log Filters
--------------------------------------------------------------------------------

--[[
    The raw firings of these are never logged. Each flavor registers one of the
    first two as its buff detection, whose signal firings the buff engine
    writes itself, decoded, through ns:LogEventNow:

    - COMBAT_LOG_EVENT_UNFILTERED, registered on every flavor but WoW Forever
      and Retail: raw combat-log traffic would bury the signal, so every aura
      landing on you is logged in full instead (ns:LogAuraApplied), and every
      revive of yours, which Good News' Jumper Cables whisper waits for (the
      ns.ClaimGoodNewsResurrect wrapper above).
    - UNIT_AURA, registered for the player on WoW Forever and Retail, and for
      your target on every flavor: its update table can't be logged as text,
      so each added aura on you is logged with the gate that decided it
      instead (ns:LogAuraUpdate); your target's aren't logged.
    - SPELL_UPDATE_COOLDOWN, registered while Drive-By Buffs is on: it fires
      constantly, carries nothing the add-on acts on, and only redraws the
      window's cooldown swipes.
]]
ns.DIAGNOSTIC_EVENT_EXCLUDE = {
	COMBAT_LOG_EVENT_UNFILTERED = true,
	UNIT_AURA = true,
	SPELL_UPDATE_COOLDOWN = true,
}

--[[
    The spell ids Good News acts on: every cast id of every row this client can
    cast, read from the same rows its lookup is built from (ns.GetGoodNewsRows),
    so the filter can't drift from what the feature matches. The rows are built
    once per session, so the set is too, and rebuilt only if they ever change.
]]
local correlatedRows, correlatedSpells

local function IsCorrelatedSpell(spellID)
	if not ns.GetGoodNewsRows then
		return false
	end
	local rows = ns.GetGoodNewsRows()
	if rows ~= correlatedRows then
		correlatedRows, correlatedSpells = rows, {}
		for _, info in ipairs(rows or {}) do
			for _, id in ipairs(info.spellIds) do
				correlatedSpells[id] = true
			end
		end
	end
	return correlatedSpells[spellID] == true
end

--[[
    Good News' two spellcast events fire for every cast you and your pet make
    (an imp's Firebolt, a hunter's Auto Shot), and their id is the spell:
    UNIT_SPELLCAST_SENT is (unit, target, castGUID, spellID) and
    UNIT_SPELLCAST_SUCCEEDED is (unit, castGUID, spellID). A cast of a spell
    Good News tracks logs in full; every other one is counted at the end.
    On WoW Forever SUCCEEDED is Dispels & Cures' instead, firing for every
    nearby player's casts, and only a cure on ns.CURE_SPELLS, the one cast it
    acts on there, logs in full. On every flavor your own cast from a
    Drive-By Buffs window icon logs in full too: the window marks the buff
    given on it, matched by name as ns.OnReturnFavorCastSucceeded matches it.
]]
local function IsCureSpell(spellID)
	return ns.CURE_SPELLS ~= nil and ns.CURE_SPELLS[spellID] ~= nil
end

local function IsWindowCast(spellID, unit)
	local cast = ns.GetReturnFavorLastCast and ns.GetReturnFavorLastCast()
	if not (cast and cast.name) or not ns.IsPlain(unit) or unit ~= "player" then
		return false
	end
	return C_Spell.GetSpellName(spellID) == cast.name
end

local IsFeatureSpell = ns.DISPELS_FROM_CASTS and IsCureSpell or IsCorrelatedSpell

ns.DIAGNOSTIC_MESSAGE_EVENTS = {
	UNIT_SPELLCAST_SENT = {
		id = 4,
		correlates = IsCorrelatedSpell,
	},
	UNIT_SPELLCAST_SUCCEEDED = {
		id = 3,
		correlates = function(spellID, _, unit)
			return IsFeatureSpell(spellID) or IsWindowCast(spellID, unit)
		end,
	},
}

--------------------------------------------------------------------------------
-- Name Lookups
--------------------------------------------------------------------------------

--[[
    The command this client gives an emote token, through ns.GetEmoteCommand as
    the panels name it; nil when the client has no such emote, where the
    accessor would fall back to the bare token.
]]
local function EmoteCommand(token)
	return ns.IsClientEmote(token) and ns.GetEmoteCommand(token) or nil
end

--[[
    Every record TFTB shows or matches by the name this client gives it, for
    the Localization tab's Game Names report, built at load from this client's
    data. Each row reads the name exactly as the features do:

    - every ns.GAME_IDS constant, a spell named through C_Spell.GetSpellName
      (what ns.GetSpellLink builds the panel samples from), requested when it
      loads late;
    - the client's seconds, minutes and hours strings, through
      ns.FormatDuration as every timer dropdown in the options panels and the
      mini-map menu labels its choices, with the sample count in the ID cell (1, 2
      and 5, one count per plural form a Slavic locale has);
    - every curated emote token the Give Thanks and Thank You panels pick
      from, then the ones Wave to Friends starts its lists on, each named by
      the command this client gives it (NIL means the client has no such
      emote, so a pick of it never plays);
    - every Good News row, by the record the Tracked Abilities panel labels it
      with (its labelItem or first item through C_Item.GetItemNameByID, else
      its first spell through C_Spell.GetSpellName), then every other item a
      row casts, since the whisper names the very item used; a spell row's
      ranks share its first spell's name, so that one stands for them all;
    - every Drive-By Buffs rank list, by its first spell through
      C_Spell.GetSpellName, as the Drive-By Buffs panel and the macro name it;
    - every Dispels & Cures cure spell, where this client's data has them,
      through C_Spell.GetSpellName, as the print's link names it;
    - the class name over each class's rows, from LOCALIZED_CLASS_NAMES_MALE
      as the panel reads it.
]]
ns.DIAGNOSTIC_NAME_LOOKUPS = {}

do
	local rows = ns.DIAGNOSTIC_NAME_LOOKUPS

	for _, constant in ipairs(SortedKeys(ns.GAME_IDS or {})) do
		local id = ns.GAME_IDS[constant]
		rows[#rows + 1] = {
			constant = constant,
			kind = "spell",
			id = id,
			lookup = function()
				return C_Spell.GetSpellName(id)
			end,
			request = function()
				C_Spell.RequestLoadSpellData(id)
			end,
		}
	end

	-- { constant, seconds per count, counts }; minutes and hours word the longer timers.
	for _, unit in ipairs({
		{ "D_SECONDS", 1, { 1, 2, 5 } },
		{ "D_MINUTES", 60, { 1, 2, 5 } },
		{ "D_HOURS", 3600, { 1 } },
	}) do
		local constant, size = unit[1], unit[2]
		for _, count in ipairs(unit[3]) do
			rows[#rows + 1] = {
				constant = constant,
				kind = "globalString",
				id = count,
				lookup = function()
					return ns.FormatDuration(count * size)
				end,
			}
		end
	end

	local tokens, seen = {}, {}
	local function AddToken(token)
		if not seen[token] then
			seen[token] = true
			tokens[#tokens + 1] = token
		end
	end
	for _, emote in ipairs(ns.Data.EMOTES) do
		AddToken(emote.token)
	end
	local wave = ns.DATABASE_DEFAULTS.profile.wave
	for _, set in ipairs({ wave.friendEmotes, wave.guildEmotes }) do
		for _, token in ipairs(SortedKeys(set)) do
			AddToken(token)
		end
	end
	for _, token in ipairs(ns.Data.WAVE_CUSTOM_DEFAULT_EMOTES) do
		AddToken(token)
	end

	for _, token in ipairs(tokens) do
		rows[#rows + 1] = {
			constant = token,
			kind = "emote",
			id = token,
			lookup = function()
				return EmoteCommand(token)
			end,
		}
	end

	local function AddItem(constant, itemId)
		rows[#rows + 1] = {
			constant = constant,
			kind = "item",
			id = itemId,
			lookup = function()
				return C_Item.GetItemNameByID(itemId)
			end,
			request = function()
				C_Item.RequestLoadItemDataByID(itemId)
			end,
		}
	end

	local classes, classSeen = {}, {}
	for index, ability in ipairs(ns.GOOD_NEWS_ABILITIES or {}) do
		local constant = string.format("GOOD_NEWS_ABILITIES[%d]", index)
		local triggers = ability.triggers or {}
		local labelItem = ability.labelItem
		for _, trigger in ipairs(triggers) do
			labelItem = labelItem or trigger.item
		end
		local named = {}
		if labelItem then
			named[labelItem] = true
			AddItem(constant, labelItem)
		elseif triggers[1] then
			local spellId = triggers[1].spell
			rows[#rows + 1] = {
				constant = constant,
				kind = "spell",
				id = spellId,
				lookup = function()
					return C_Spell.GetSpellName(spellId)
				end,
				request = function()
					C_Spell.RequestLoadSpellData(spellId)
				end,
			}
		end
		for _, trigger in ipairs(triggers) do
			if trigger.item and not named[trigger.item] then
				named[trigger.item] = true
				AddItem(constant, trigger.item)
			end
		end
		if ability.class and not classSeen[ability.class] then
			classSeen[ability.class] = true
			classes[#classes + 1] = ability.class
		end
	end
	-- Drive-By Buffs' lists: every rank shares the name its first spell has, so the first stands for them all.
	local returnBuffSpells = ns.RETURN_BUFF_SPELLS or {}
	for _, class in ipairs(SortedKeys(returnBuffSpells)) do
		for index, ranks in ipairs(returnBuffSpells[class]) do
			local spellId = ranks[1]
			rows[#rows + 1] = {
				constant = string.format("RETURN_BUFF_SPELLS.%s[%d]", class, index),
				kind = "spell",
				id = spellId,
				lookup = function()
					return C_Spell.GetSpellName(spellId)
				end,
				request = function()
					C_Spell.RequestLoadSpellData(spellId)
				end,
			}
		end
	end

	-- Dispels & Cures' cures, where this client has them: the print links the cure by its name.
	local cures = type(ns.CURE_SPELLS) == "table" and ns.CURE_SPELLS or {}
	for _, spellId in ipairs(SortedKeys(cures)) do
		rows[#rows + 1] = {
			constant = "CURE_SPELLS",
			kind = "spell",
			id = spellId,
			lookup = function()
				return C_Spell.GetSpellName(spellId)
			end,
			request = function()
				C_Spell.RequestLoadSpellData(spellId)
			end,
		}
	end

	table.sort(classes)
	for _, class in ipairs(classes) do
		rows[#rows + 1] = {
			constant = "LOCALIZED_CLASS_NAMES_MALE",
			kind = "globalString",
			id = class,
			lookup = function()
				return LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[class]
			end,
		}
	end
end

--------------------------------------------------------------------------------
-- Message Length
--------------------------------------------------------------------------------

-- A macro body's ceiling, measured in bytes with #body, as the Style Guide's Message Length rule asks.
local MACRO_MAX_LENGTH = 255

-- The longest duration a Good News whisper names: it says one only under a minute.
local GOOD_NEWS_LONGEST_SECONDS = 59

--[[
    The longest link a Good News whisper can carry on this client, and the
    ability it belongs to: over every row this client can cast, each cast's
    spell link (ns.GetBuffLink) and each item's link where the client has the
    item loaded, the two links the whisper picks between.
]]
local function LongestGoodNewsLink()
	local link, label = "", nil
	local function Consider(candidate, name)
		if candidate and #candidate > #link then
			link, label = candidate, name
		end
	end
	for _, info in ipairs(ns.GetGoodNewsRows and ns.GetGoodNewsRows() or {}) do
		for _, spellId in ipairs(info.spellIds) do
			Consider(ns.GetBuffLink(spellId), C_Spell.GetSpellName(spellId) or spellId)
		end
		for _, itemId in ipairs(info.itemIds) do
			local name, itemLink = C_Item.GetItemInfo(itemId)
			Consider(itemLink, name or itemId)
		end
	end
	return link, label
end

--[[
    Every whisper and macro TFTB sends or writes, for the Localization tab's
    Message Length report, built at report time through the add-on's own
    builders. Returns rows of { label, ceiling, text } and a list of notes. The
    ceiling is in bytes, so the overflow canary is the widest-encoding locale,
    usually ruRU.

    Each Give Thanks whisper box, in the player's own words, carries the link
    of whatever buff landed, and no list of buffs bounds that, so each filled
    box is built with the panels' sample spell
    (ns.GAME_IDS.SAMPLE_BUFF_SPELL_ID) and a note says how long any buff's
    link can run before it goes over. A whisper that runs over is sent as the
    default text instead, so the row never reads OVER, and a second note says
    when the player's own text fell back. The Good News whisper, sent only
    where Good-News.lua loads, is bounded by this client's rows, so it is
    built at its longest: the longest link any tracked ability carries and the
    longest duration the whisper names, with the same fallback note. Each
    Thank You button's whisper is the player's own text, shown only when set,
    filled with the sample name and cut to the limit as sent, with a note when
    the cut bites; each Thank You macro body is its button's command; and the
    Drive-By Buffs macro is built at its longest for this character.
]]
local function MessageRows()
	local rows, notes = {}, {}

	local sampleID = ns.GAME_IDS and ns.GAME_IDS.SAMPLE_BUFF_SPELL_ID
	local sampleLink = sampleID and ns.GetBuffLink(sampleID) or ""
	local strangers = ns.db and ns.db.profile.strangers
	local sampleName = ns.SAMPLE_NAMES.MAGE
	local defaultTemplate = ns.GetDefaultThanksWhisper()
	local defaultWhisper = ns:BuildThanksWhisper(defaultTemplate, sampleLink, sampleName) or ""
	-- Box 1 always, read as the default before any profile exists; boxes 2 and 3 only once filled in.
	for box, field in ipairs({ "whisperMessage", "whisperMessage2", "whisperMessage3" }) do
		local template = strangers and strangers[field]
		if box == 1 then
			template = template or defaultTemplate
		end
		if type(template) == "string" and template ~= "" then
			local whisper = ns:BuildThanksWhisper(template, sampleLink, sampleName) or ""
			rows[#rows + 1] = {
				label = "Thank-you whisper " .. box,
				ceiling = ns.CHAT_MESSAGE_MAX_LENGTH,
				text = whisper,
			}
			notes[#notes + 1] = string.format(
				"Thank-you whisper %d is shown with %s; it fits any buff whose link runs %d bytes or less.",
				box,
				tostring(sampleID and C_Spell.GetSpellName(sampleID) or sampleID),
				ns.CHAT_MESSAGE_MAX_LENGTH - (#whisper - #sampleLink)
			)
			if template ~= defaultTemplate and whisper ~= "" and whisper == defaultWhisper then
				notes[#notes + 1] = string.format(
					"Your own text in whisper box %d runs past the limit with this buff, so the default text is shown and sent instead; a buff with a shorter link may still send yours.",
					box
				)
			end
		end
	end

	local goodNews = ns.db and ns.db.profile.goodNews
	local goodNewsTemplate = goodNews and goodNews.whisperMessage or ns.GetDefaultGoodNewsWhisper()
	-- The WoW Forever and Retail TOCs leave Good-News.lua out, so it sends no Good News whisper there.
	if not ns.ClaimGoodNewsResurrect then
		notes[#notes + 1] = "Good News isn't on this client, so it sends no whisper."
	elseif goodNewsTemplate == "" then
		notes[#notes + 1] = "The Good News whisper text is empty, so Good News sends nothing."
	else
		local link, label = LongestGoodNewsLink()
		local longest, typedOver = "", false
		for count = 0, GOOD_NEWS_LONGEST_SECONDS do
			local seconds = count > 0 and count or nil
			local message = ns:BuildGoodNewsWhisper(goodNewsTemplate, link, sampleName, seconds) or ""
			if #message > #longest then
				longest = message
			end
			typedOver = typedOver
				or #ns.FillGoodNewsWhisper(goodNewsTemplate, link, sampleName, seconds) > ns.CHAT_MESSAGE_MAX_LENGTH
		end
		rows[#rows + 1] = {
			label = "Good News whisper",
			ceiling = ns.CHAT_MESSAGE_MAX_LENGTH,
			text = longest,
		}
		notes[#notes + 1] = string.format(
			"The Good News whisper is shown with the longest link of any ability this client tracks (%s) and its longest duration, so every other one is shorter.",
			tostring(label or "none on this client")
		)
		if typedOver and goodNewsTemplate ~= ns.GetDefaultGoodNewsWhisper() then
			notes[#notes + 1] =
				"Your own Good News text runs past the limit with that ability, so the default text is shown and sent instead; a shorter ability may still send yours."
		end
	end

	local profile = ns.db and ns.db.profile
	for _, button in ipairs(ns.Data.THANK_YOU_BUTTONS) do
		local config = profile and profile[button.profileKey]
		local message = config and config.message
		if type(message) == "string" and message ~= "" then
			-- Filled as sent, with {name} as the sample name; the builder cuts it to the limit.
			local sent = ns.FillThankYouWhisper(message, sampleName)
			rows[#rows + 1] = {
				label = "Thank You whisper (" .. button.command .. ")",
				ceiling = ns.CHAT_MESSAGE_MAX_LENGTH,
				text = sent,
			}
			local typed = message:gsub("{name}", function()
				return sampleName
			end)
			if #typed > #sent then
				notes[#notes + 1] = string.format(
					"The %s whisper runs past the limit with this name, so its end is cut off when sent.",
					button.command
				)
			end
		end
	end
	for _, button in ipairs(ns.Data.THANK_YOU_BUTTONS) do
		rows[#rows + 1] = {
			label = "Thank You macro (" .. button.macroName .. ")",
			ceiling = MACRO_MAX_LENGTH,
			text = button.command,
		}
	end

	--[[
	    The Drive-By Buffs macro, in the longest shape Features/Buff-Back.lua writes
	    it, aimed at the last buffer ("/cleartarget", "/targetexact Name",
	    "/cast [help] Buff(Rank N)"), at its longest for this character: the
	    longest cast line any buff on offer can take, with the longest rank text
	    of any rank this character knows of it where the client has ranks, aimed
	    at the last buffer, or the sample name while nobody has buffed this
	    character lately. The Drive-By Buffs window's icons cast the same three
	    lines.
	]]
	if ns.GetBuffBackChoices then
		local _, sorting = ns.GetBuffBackChoices()
		local _, class = UnitClass("player")
		local hasRanks = (ns.EXPANSION or 1) <= 3 and C_Spell.GetSpellLevelLearned ~= nil
		-- The longest rank text each buff name can carry, over the ranks this character knows.
		local rankText = {}
		local function AddRanks(spellIds)
			for _, spellId in ipairs(spellIds) do
				local name = IsPlayerSpell and IsPlayerSpell(spellId) and C_Spell.GetSpellName(spellId)
				local text = name and C_Spell.GetSpellSubtext(spellId)
				if text and text ~= "" and #text > #(rankText[name] or "") then
					rankText[name] = text
				end
			end
		end
		if hasRanks then
			for _, ranks in ipairs(ns.RETURN_BUFF_SPELLS and ns.RETURN_BUFF_SPELLS[class] or {}) do
				AddRanks(ranks)
			end
			for _, info in ipairs(ns.GetGoodNewsRows()) do
				if info.row.class == class then
					AddRanks(info.spellIds)
				end
			end
		end
		local longest = ""
		for _, spellId in ipairs(sorting) do
			local name = C_Spell.GetSpellName(spellId) or ""
			local castText = rankText[name] and (name .. "(" .. rankText[name] .. ")") or name
			if #castText > #longest then
				longest = castText
			end
		end
		if longest == "" then
			notes[#notes + 1] = "This character knows no buff Drive-By Buffs offers, so it writes no macro."
		else
			local target = ns.GetBuffBackTarget() or sampleName
			rows[#rows + 1] = {
				label = "Drive-By Buffs macro (" .. ns.Data.BUFF_BACK_MACRO .. ")",
				ceiling = MACRO_MAX_LENGTH,
				text = "/cleartarget\n/targetexact " .. target .. "\n/cast [help] " .. longest,
			}
		end
	end

	return rows, notes
end

--[[
    One [OK] or [OVER] line per message with its byte length against its
    ceiling, the message itself beneath it, then the notes. It builds strings
    only: nothing is sent and no macro is written.
]]
function ns:BuildMessageLengthReport()
	local rows, notes = MessageRows()
	local lines = { GetClientHeader(), "" }
	for _, row in ipairs(rows) do
		local text = row.text or ""
		lines[#lines + 1] = string.format(
			"[%s] %s: %d / %d bytes",
			#text > row.ceiling and "OVER" or "OK",
			row.label,
			#text,
			row.ceiling
		)
		lines[#lines + 1] = "    " .. ns.DiagnosticShownText(text)
	end
	if #notes > 0 then
		lines[#lines + 1] = ""
		for _, note in ipairs(notes) do
			lines[#lines + 1] = note
		end
	end
	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Validate Data Sources
--------------------------------------------------------------------------------

--[[
    One entry per data file, and one report row per entry on the Data tab,
    which the kit builds. Each entry's label is the table-name
    part of its file name, so ns.DataSourceFileName can name the file this
    client's folder built. Each source names the static table on ns and its kind,
    and reaches its ids through collect(tbl), which returns { id, key, row }
    entries. dataColumns carries the shipped row's own values as
    { header, getter(key, row) }, so the export sets what the file says beside
    what the client says.
]]

--[[
    Every id a Good News row names, of one kind: "spell" for each trigger's
    cast and, where it differs, the aura it leaves; "item" for each trigger's
    item and the row's labelItem. Each id appears once per row, keyed by the
    row's position, with the part of the row it came from.
]]
local function CollectAbilityIds(abilities, kind)
	local found = {}
	for index, row in ipairs(abilities) do
		local seen = {}
		local function Add(id, role)
			if type(id) == "number" and not seen[id] then
				seen[id] = true
				found[#found + 1] = { id = id, key = index, row = { ability = row, role = role } }
			end
		end
		if kind == "item" then
			Add(row.labelItem, "label")
		end
		for _, trigger in ipairs(row.triggers or {}) do
			if kind == "spell" then
				Add(trigger.spell, "cast")
				Add(trigger.aura, "aura")
			else
				Add(trigger.item, "item")
			end
		end
	end
	return found
end

-- A Good News row's position, class (blank for an item row), detect type and the part of the row the id came from.
local ABILITY_DATA_COLUMNS = {
	{
		"DATA_ROW",
		function(key)
			return key
		end,
	},
	{
		"DATA_CLASS",
		function(_, entry)
			return entry.ability.class or ""
		end,
	},
	{
		"DATA_DETECT",
		function(_, entry)
			return entry.ability.detect
		end,
	},
	{
		"DATA_ROLE",
		function(_, entry)
			return entry.role
		end,
	},
}

--[[
    Every spell id in Drive-By Buffs' rank lists, keyed by class and the list's
    position in it, with its rank's position in the list (lowest first) and
    the list itself, for its traits. Classes come out sorted, so the export
    reads in a fixed order.
]]
local function CollectReturnBuffIds(spellsByClass)
	local found = {}
	for _, class in ipairs(SortedKeys(spellsByClass)) do
		for index, ranks in ipairs(spellsByClass[class]) do
			for rank, spellId in ipairs(ranks) do
				found[#found + 1] =
					{ id = spellId, key = class .. "[" .. index .. "]", row = { rank = rank, ranks = ranks } }
			end
		end
	end
	return found
end

-- The traits a Drive-By Buffs list carries beside its ids, which decide who it's offered to.
local RETURN_BUFF_TRAITS = { "covers", "exclusive", "manaOnly", "noCasters", "situational" }

-- A Drive-By Buffs id's class and list position, its rank's position in that list, and the list's traits.
local RETURN_BUFF_DATA_COLUMNS = {
	{
		"DATA_ROW",
		function(key)
			return key
		end,
	},
	{
		"DATA_RANK",
		function(_, entry)
			return entry.rank
		end,
	},
	{
		"DATA_TRAITS",
		function(_, entry)
			local traits = {}
			for _, trait in ipairs(RETURN_BUFF_TRAITS) do
				local value = entry.ranks[trait]
				if value ~= nil then
					traits[#traits + 1] = value == true and trait or (trait .. "=" .. tostring(value))
				end
			end
			return table.concat(traits, " ")
		end,
	},
}

ns.DIAGNOSTIC_DATA_SOURCES = {
	-- { label, sources = { { table, kind, collect, dataColumns } } }
	{
		label = "Game-IDs",
		sources = {
			{
				table = "GAME_IDS",
				kind = "spell",
				collect = function(ids)
					local found = {}
					for constant, id in pairs(ids) do
						found[#found + 1] = { id = id, key = constant, row = id }
					end
					return found
				end,
				dataColumns = {
					{
						"DATA_CONSTANT",
						function(key)
							return key
						end,
					},
				},
			},
			-- Texture file IDs, which no client API looks up, so the report counts them.
			{ table = "THANK_YOU_MACRO_ICONS", kind = "other" },
			{
				table = "RETURN_BUFF_SPELLS",
				kind = "spell",
				collect = CollectReturnBuffIds,
				dataColumns = RETURN_BUFF_DATA_COLUMNS,
			},
		},
	},
	-- Game-IDs' CURE_SPELLS row joins it below, only where Dispels & Cures matches cure casts (WoW Forever).
	{
		label = "Emote-Groups",
		sources = {
			-- Emote tokens, which no client API looks up by ID, so the report counts them.
			{ table = "EMOTE_GROUP_BY_TOKEN", kind = "other" },
		},
	},
	{
		label = "Good-News-Abilities",
		sources = {
			{
				table = "GOOD_NEWS_ABILITIES",
				kind = "spell",
				collect = function(abilities)
					return CollectAbilityIds(abilities, "spell")
				end,
				dataColumns = ABILITY_DATA_COLUMNS,
			},
			{
				table = "GOOD_NEWS_ABILITIES",
				kind = "item",
				collect = function(abilities)
					return CollectAbilityIds(abilities, "item")
				end,
				dataColumns = ABILITY_DATA_COLUMNS,
			},
		},
	},
}

--[[
    Dispels & Cures' cure spells. Only WoW Forever matches cure casts, so the
    row is added only there; every other folder declares the table empty.
    Each id comes with the debuff types it clears.
]]
if ns.DISPELS_FROM_CASTS then
	local gameIds = ns.DIAGNOSTIC_DATA_SOURCES[1].sources
	gameIds[#gameIds + 1] = {
		table = "CURE_SPELLS",
		kind = "spell",
		collect = function(cures)
			local found = {}
			for spellId, types in pairs(cures) do
				found[#found + 1] = { id = spellId, key = spellId, row = types }
			end
			return found
		end,
		dataColumns = {
			{
				"DATA_CLEARS",
				function(_, types)
					return table.concat(types, " ")
				end,
			},
		},
	}
end

--------------------------------------------------------------------------------
-- Display Context
--------------------------------------------------------------------------------

--[[
    Answers "the mini-map button is gone / off-screen" and "hovering the button
    shows nothing" reports: screen size, UI scale, the button's saved placement
    and its Enable Mini-map Button switch, and whether its menu loaded and is
    wired to the button. Read-only.
]]

-- True when Escape's list of frames to close holds the menu (Features/Minimap-Menu.lua).
local function MenuClosesOnEscape()
	local menuName = ADDON_NAME .. "Menu"
	for _, name in ipairs(type(UISpecialFrames) == "table" and UISpecialFrames or {}) do
		if name == menuName then
			return true
		end
	end
	return false
end

function ns:BuildDisplayContextReport()
	local lines = { GetClientHeader(), "" }

	local width, height = GetPhysicalScreenSize()
	lines[#lines + 1] = string.format("Physical screen size: %s x %s", tostring(width), tostring(height))
	lines[#lines + 1] = string.format("UIParent scale: %s", tostring(UIParent and UIParent:GetScale()))
	lines[#lines + 1] = string.format("uiScale CVar: %s", tostring(GetCVar("uiScale")))

	lines[#lines + 1] = ""
	local LibDBIcon = LibStub("LibDBIcon-1.0")
	local button = LibDBIcon:GetMinimapButton(ADDON_NAME)
	-- Without the data object, login never registers a button.
	lines[#lines + 1] = string.format("Data broker object: %s", ns.dataBrokerObject and "present" or "MISSING")
	lines[#lines + 1] = string.format("Minimap button created: %s", button and "yes" or "no")
	if button then
		lines[#lines + 1] = string.format(
			"Minimap button shown: %s, visible: %s",
			tostring(button:IsShown() and true or false),
			tostring(button:IsVisible() and true or false)
		)
	end

	-- The Enable Mini-map Button switch on the General panel is this hide flag, inverted.
	local minimap = ns.db and ns.db.profile.minimap
	if type(minimap) == "table" then
		lines[#lines + 1] = string.format("Minimap button hidden: %s", tostring(minimap.hide or false))
		lines[#lines + 1] = string.format("Minimap saved angle: %s", tostring(minimap.minimapPos))
	else
		lines[#lines + 1] = "Minimap saved position: (none yet)"
	end

	--[[
	    Hovering the button opens the menu, and a click runs the menu's click
	    table; both go through ns.minimapMenu, which returns early until the
	    database is open. A TOC missing the menu's files leaves it nil and the
	    hover does nothing.
	]]
	local broker = ns.dataBrokerObject
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format(
		"Menu loaded: %s, database open: %s",
		type(ns.minimapMenu) == "table" and "yes" or "MISSING",
		ns.db and "yes" or "no"
	)
	lines[#lines + 1] = string.format(
		"Button hover opens menu: %s, click runs menu clicks: %s",
		tostring(type(broker) == "table" and type(broker.OnEnter) == "function"),
		tostring(type(broker) == "table" and type(broker.OnClick) == "function" and type(ns.minimapMenu) == "table")
	)
	lines[#lines + 1] = string.format(
		"Menu open now: %s, closes on Escape: %s",
		tostring(type(ns.IsMenuShown) == "function" and ns.IsMenuShown() or false),
		tostring(MenuClosesOnEscape())
	)
	lines[#lines + 1] = string.format("Feature rows: %d", #(ns.FEATURES or {}))

	--[[
	    Where a dragged position lives, link by link: LibDBIcon's drag handler
	    computes the angle with math.atan2 every frame and writes it into the
	    button's db, which has to be the very table AceDB saves, and the raw
	    SavedVariables value is what the client writes at logout.
	]]
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format("math.atan2 present: %s", tostring(type(math.atan2) == "function"))
	lines[#lines + 1] = string.format("LibDBIcon-1.0 minor: %s", tostring(LibStub.minors["LibDBIcon-1.0"]))
	if button then
		lines[#lines + 1] = string.format("Button db present: %s", tostring(button.db ~= nil))
		lines[#lines + 1] = string.format(
			"Button db is ns.db.profile.minimap: %s",
			tostring(button.db ~= nil and minimap ~= nil and button.db == minimap)
		)
		lines[#lines + 1] = string.format("Button db.minimapPos: %s", tostring(button.db and button.db.minimapPos))
	end
	local saved = _G[ns.SAVED_VARIABLES_NAME]
	local profileName = ns.db and ns.db:GetCurrentProfile() or "Default"
	local savedProfiles = type(saved) == "table" and saved.profiles
	local savedProfile = type(savedProfiles) == "table" and savedProfiles[profileName]
	local savedMinimap = type(savedProfile) == "table" and savedProfile.minimap
	lines[#lines + 1] = string.format(
		"%s.profiles[%q].minimap.minimapPos: %s",
		ns.SAVED_VARIABLES_NAME,
		profileName,
		tostring(type(savedMinimap) == "table" and savedMinimap.minimapPos or nil)
	)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Reports
--------------------------------------------------------------------------------

--[[
    TFTB's own reports, by tab. The kit adds its shared ones around them:
    Saved Variables and Other Add-ons after Settings, Locale Context and Game
    Names ahead of Message Length.
]]
ns.DIAGNOSTIC_REPORTS_OWN = {
	settings = {
		{
			id = "context",
			title = "Buff Reactions Context",
			description = "Shows your character and profile, how buffs are detected and whether that is ready right now, the thank-yous waiting for combat to end and, on WoW Forever and Retail, whether the after-combat buff check is still to come and whether it has the buffs on you to check against, how this client learns who cured you, whether the game is holding add-on chat back, Give Thanks' switches, whisper text, picked emotes, the latest buffs it reacted to, ignored buffs and cooldowns, how this client's emotes sort into the panel's groups, your current target, sound settings, and each Thank You button's command, macro and its icon, whisper and emotes.",
			build = function()
				return ns:BuildContextReport()
			end,
		},
		{
			id = "wave",
			title = "Wave to Friends Context",
			description = "Shows every switch and rule that can stop a wave, the Custom List, guilds and picked emotes, and how Wave to Friends reads your current target: friend, Battle.net friend, guild, Custom List entry, whether they were waved at too recently, and which list would greet them.",
			build = function()
				return ns:BuildWaveContextReport()
			end,
		},
		{
			id = "goodNews",
			title = "Good News Context",
			description = "Shows every switch and gate that can stop a Good News whisper: who it whispers, its text, the post-loading-screen pause, hidden auras and held-back chat, your pet, every ability this client can track with whether it is ticked and which ranks you know, and how your current target reads as a recipient.",
			build = function()
				return ns:BuildGoodNewsContextReport()
			end,
		},
		{
			id = "buffBack",
			title = "Drive-By Buffs Macro Context",
			description = "Shows whether Drive-By Buffs is on, the buffs on offer, the one this character picked and the one the macro casts, who it aims at and their level, the rank it picks for them, the account macro slots, and the macro as the game holds it.",
			build = function()
				return ns:BuildBuffBackContextReport()
			end,
		},
		{
			id = "returnFavor",
			title = "Drive-By Buffs Context",
			description = "Shows whether the Drive-By Buffs window can show: its switch and keep time, whether you closed it, whether it is on screen now, whether Good to Go is listing the same players, combat, the buffs on offer and where the window sits, then each player it holds with the buffs they still lack, and how your current target reads.",
			build = function()
				return ns:BuildReturnFavorContextReport()
			end,
		},
		{
			id = "emotes",
			title = "Emote Extract",
			description = "Lists every emote this client can perform, read from the client itself, as tab-separated text: index, token, slash commands, whether it plays a voice line, and the checklist group it sorts into.",
			build = function()
				return ns:BuildEmoteReport()
			end,
		},
		{
			id = "display",
			title = "Display Context",
			description = "Shows your screen size, UI scale, the mini-map button's saved position and whether its menu can open.",
			build = function()
				return ns:BuildDisplayContextReport()
			end,
		},
	},
	localization = {
		{
			id = "messages",
			title = "Message Length",
			description = "Builds every whisper and macro "
				.. ns.L["ADDON_TITLE"]
				.. " sends or writes, in your language, and checks each one fits. Nothing is sent.",
			build = function()
				return ns:BuildMessageLengthReport()
			end,
			count = { "OVER", ns.DiagnosticsStrings.MESSAGES_ALL_FIT, ns.DiagnosticsStrings.MESSAGES_SOME_OVER },
		},
	},
}
