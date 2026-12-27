local _, ns = ...

--[[
    Dispels & Cures on WoW Forever. Classic Era and TBC Anniversary read who
    cleared a debuff off you straight from the combat log (Buff-Tracking's
    SPELL_DISPEL branch); WoW Forever gives add-ons no combat log, so this
    pairs the two halves it can see instead:

    - A cure cast: UNIT_SPELLCAST_SUCCEEDED for a friendly player outside your
      group, on any unit token that shows them (target, mouseover, a
      nameplate), for a spell on ns.CURE_SPELLS.
    - A debuff leaving you: UNIT_AURA's removedAuraInstanceIDs, for a debuff
      whose type that spell clears and that wasn't about to run out anyway.

    The two arriving within MATCH_WINDOW of each other, in either order, is
    read as that player curing you, and handed to ns.HandleStrangersCure. Out
    of combat only: Buff-Tracking only passes on aura updates it can read, and
    a cast in combat is let go.
]]

if not ns.DISPELS_FROM_CASTS then
	return
end

--------------------------------------------------------------------------------
-- State
--------------------------------------------------------------------------------

-- How far apart, in seconds, a cure cast and a debuff leaving you can land and still be paired.
local MATCH_WINDOW = 1

-- A debuff this close to its own end, in seconds, ran out rather than being cleared.
local EXPIRY_SLACK = 0.5

local playerGUID

-- [auraInstanceID] = { dispelType, expirationTime }, the debuffs on you that some cure can clear.
local knownDebuffs = {}

-- Recent cure casts by strangers, { guid, name, spellID, types, time }, oldest first.
local casts = {}

-- Recent debuffs that left you, { dispelType, time }, oldest first.
local removals = {}

-- [castGUID] = time: one cast fires once for every unit token that shows the caster.
local seenCasts = {}

--------------------------------------------------------------------------------
-- Matching
--------------------------------------------------------------------------------

local function Prune(list, now)
	local kept = {}
	for _, item in ipairs(list) do
		if now - item.time <= MATCH_WINDOW then
			kept[#kept + 1] = item
		end
	end
	return kept
end

local function Clears(cast, dispelType)
	for _, clears in ipairs(cast.types) do
		if clears == dispelType then
			return true
		end
	end
	return false
end

--[[
    Pair each recent removal with the earliest recent cast that clears its
    type. A matched cast is spent, so one cure thanks its caster once.
]]
local function Match()
	local now = GetTime()
	casts = Prune(casts, now)
	removals = Prune(removals, now)
	for castGUID, seenAt in pairs(seenCasts) do
		if now - seenAt > MATCH_WINDOW then
			seenCasts[castGUID] = nil
		end
	end

	local r = 1
	while r <= #removals do
		local removal = removals[r]
		local matched
		for c, cast in ipairs(casts) do
			if Clears(cast, removal.dispelType) and math.abs(cast.time - removal.time) <= MATCH_WINDOW then
				matched = c
				break
			end
		end
		if matched then
			local cast = table.remove(casts, matched)
			table.remove(removals, r)
			if ns.diagnostics and ns.diagnostics.logging then
				ns:LogEventNow("UNIT_AURA", "CURED", cast.spellID, cast.name, removal.dispelType)
			end
			ns.HandleStrangersCure(cast.guid, cast.name, cast.spellID)
		else
			r = r + 1
		end
	end
end

--------------------------------------------------------------------------------
-- Debuffs On You
--------------------------------------------------------------------------------

local function IsOn()
	return ns.IsFeatureOn("strangers") and ns.db.profile.strangers.dispelsEnabled
end

-- Remember every debuff on you that a cure can clear. Buff-Tracking only calls in while auras can be read.
local function ReadDebuffs()
	local known = {}
	for i = 1, 40 do
		local aura = C_UnitAuras.GetDebuffDataByIndex("player", i, "HARMFUL")
		if not aura then
			break
		end
		if ns.IsPlain(aura) then
			local instanceID, dispelType, expires = aura.auraInstanceID, aura.dispelName, aura.expirationTime
			if
				instanceID
				and dispelType
				and ns.IsPlain(instanceID)
				and ns.IsPlain(dispelType)
				and ns.IsPlain(expires)
			then
				known[instanceID] = { dispelType = dispelType, expirationTime = expires or 0 }
			end
		end
	end
	knownDebuffs = known
end

-- Diagnostics: the debuffs on you that a cure can clear, as last read.
function ns.GetCureDebuffs()
	return knownDebuffs
end

local function RanOut(debuff, now)
	local expires = debuff.expirationTime
	return expires > 0 and expires - now <= EXPIRY_SLACK
end

--[[
    Buff-Tracking hands over each UNIT_AURA on you that it can read, out of
    combat. The debuffs that left are noted before the list is read again.
]]
function ns.OnCureAuraUpdate(updateInfo)
	if not IsOn() then
		return
	end
	if not ns.IsPlain(updateInfo) or not updateInfo then
		ReadDebuffs()
		return
	end
	local isFullUpdate = updateInfo.isFullUpdate
	local removed = updateInfo.removedAuraInstanceIDs
	if ns.IsPlain(isFullUpdate) and not isFullUpdate and removed and ns.IsPlain(removed) then
		local now = GetTime()
		local any = false
		for _, instanceID in ipairs(removed) do
			local debuff = ns.IsPlain(instanceID) and knownDebuffs[instanceID]
			if debuff and not RanOut(debuff, now) then
				removals[#removals + 1] = { dispelType = debuff.dispelType, time = now }
				any = true
			end
		end
		if any then
			Match()
		end
	end
	ReadDebuffs()
end

--------------------------------------------------------------------------------
-- Cure Casts
--------------------------------------------------------------------------------

--[[
    A cure cast by a friendly player outside your group, seen on any unit token
    that shows them. A secret value anywhere along the way drops the cast.
    Called from Core's one UNIT_SPELLCAST_SUCCEEDED handler.
]]
function ns.OnCureCastSucceeded(unit, castGUID, spellID)
	if not IsOn() then
		return
	end
	if not (ns.IsPlain(unit) and ns.IsPlain(castGUID) and ns.IsPlain(spellID)) then
		return
	end
	local types = ns.CURE_SPELLS[spellID]
	if not types or not castGUID or seenCasts[castGUID] then
		return
	end
	if not ns.IsBuffTrackingReady() or InCombatLockdown() then
		return
	end

	-- Read on first use; a character's GUID never changes within a session.
	playerGUID = playerGUID or UnitGUID("player")
	local guid = UnitGUID(unit)
	if not guid or not ns.IsPlain(guid) or guid == playerGUID or not ns.IsPlayerGUID(guid) then
		return
	end
	local name = GetUnitName(unit, true)
	if not name or not ns.IsPlain(name) or name == "" then
		return
	end
	local isFriend = UnitIsFriend("player", unit)
	if not (ns.IsPlain(isFriend) and isFriend) then
		return
	end
	if ns.IsGroupMemberOrPet(guid, name) then
		return
	end

	local now = GetTime()
	seenCasts[castGUID] = now
	casts[#casts + 1] = { guid = guid, name = name, spellID = spellID, types = types, time = now }
	Match()
end
