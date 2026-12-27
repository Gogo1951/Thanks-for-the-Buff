local _, ns = ...
local Data = ns.Data
local L = ns.L

--[[
    Drive-By Buffs' list: the strangers outside your group who just buffed
    you, with the buffs of yours each one is still missing. Praise hands every
    stranger's buff here (ns.NoteFavor) as it hands it to the Drive-By Buffs macro,
    so the window hears the same buffs on every client, WoW Forever included.
    Each stranger is kept for the profile's `seconds` from their latest buff,
    up to Data.RETURN_FAVOR_MAX of them. Features/Return-Favor-Window.lua draws
    the list; lifted from Good to Go's Buff Duty (Buff-Duty-Favors.lua and
    Buff-Duty-Outsiders.lua), trimmed to strangers alone.

    Which buffs it offers: the buffs this character can cast
    (ns.GetBuffBackChoices) left ticked under Buffs to Offer, kept per
    character since each class has its own buffs; the macro picks from the
    same list. Each player is offered only the ones that suit their class and
    level, as Good to Go's Buff Duty does (BuffDuty.Wants and RankFor), the
    buffs made for their class first (ns.OrderBuffsForClass).

    Your target comes first, as Good to Go's Target list: any friendly player
    you target who is missing a buff, whether or not they buffed you, party
    and raid included. Target claims a stranger it lists, so no one is listed
    twice (Buff-Duty-Outsiders.lua).
]]

-- a secret answer on WoW Forever counts as no, rather than erroring when tested
local function Yes(value)
	return ns.IsPlain(value) and value and true or false
end

local function Settings()
	return ns.db and ns.db.profile.returnFavor
end

--------------------------------------------------------------------------------
-- Buffs to Offer
--------------------------------------------------------------------------------

-- Ticked by the player, or by default every buff but a situational one, which Good to Go also leaves off until asked.
function ns.IsReturnFavorBuffOffered(spellId)
	local picked = ns.db and ns.db.char.returnFavorBuffs[spellId]
	if picked ~= nil then
		return picked
	end
	return not ns.IsBuffSituational(spellId)
end

-- A tick changes what the macro casts too: its pick is made again from the new list.
function ns.SetReturnFavorBuffOffered(spellId, offered)
	ns.db.char.returnFavorBuffs[spellId] = offered and true or false
	ns.db.char.buffBackSpell = false
	ns.ReconcileBuffBack()
	ns.RequestReturnFavorRefresh()
end

-- The buffs on offer, in the panel's order: spell IDs this character knows and has left ticked.
function ns.GetReturnFavorBuffs()
	local _, sorting = ns.GetBuffBackChoices()
	local offered = {}
	for _, spellId in ipairs(sorting) do
		if ns.IsReturnFavorBuffOffered(spellId) then
			offered[#offered + 1] = spellId
		end
	end
	return offered
end

--------------------------------------------------------------------------------
-- Good to Go
--------------------------------------------------------------------------------

--[[
    Whether Good to Go's Buff Duty lists these strangers already: Good to Go
    loaded, with Buff Duty, its Return the Favor list and your class all on.
    Read from its saved table, which keeps only what differs from its
    defaults, so a value it never saved reads as its default: on. The window
    then steps aside, so no stranger is listed in two windows.
]]
local GOOD_TO_GO = "Good-to-Go"

-- Whether Good to Go is running; the menu's Get Good to Go line shows only while it isn't.
function ns.IsGoodToGoLoaded()
	return C_AddOns.IsAddOnLoaded(GOOD_TO_GO) and true or false
end

function ns.IsGoodToGoListingFavors()
	if not ns.IsGoodToGoLoaded() then
		return false
	end
	local saved = _G.GoodToGoDB
	local global = type(saved) == "table" and saved.global
	local window = type(global) == "table" and global.buffWindow
	if type(window) ~= "table" then
		return true
	end
	if window.enabled == false or window.favorEnabled == false then
		return false
	end
	local _, class = UnitClass("player")
	return not (type(window.showClasses) == "table" and window.showClasses[class] == false)
end

--[[
    The close button hides the window until the next login or reload, as Good
    to Go's Buff Duty does, saving nothing. The mini-map menu's Window row, the
    window's own switch and Drive-By Buffs' switch each bring it back sooner.
    The list stays, so the macro keeps working.
]]
local closedForSession = false

function ns.CloseReturnFavorWindow()
	closedForSession = true
	ns.RequestReturnFavorRefresh()
	ns.RefreshSettings()
end

function ns.IsReturnFavorWindowClosed()
	return closedForSession
end

function ns.ReopenReturnFavorWindow()
	closedForSession = false
	ns.RequestReturnFavorRefresh()
end

--[[
    Whether the window may show at all: Drive-By Buffs and the window's own
    switch both on, not closed this session, and Good to Go not listing the
    same players.
]]
function ns.IsReturnFavorWindowOn()
	return ns.IsFeatureOn("buffBack")
		and Settings().windowEnabled
		and not closedForSession
		and not ns.IsGoodToGoListingFavors()
end

--------------------------------------------------------------------------------
-- Favors
--------------------------------------------------------------------------------

local favors = {} -- stranger GUID -> { name, short, class, level, at, given = { [spellId] = true } }

-- Diagnostics: the strangers held for their buffs, by GUID.
function ns.GetReturnFavorStrangers()
	return favors
end

--[[
    Praise's hook, for every buff a stranger puts on you while Drive-By Buffs
    is on, whether or not Give Thanks is. Kept for `seconds` from their latest
    buff; over the cap, the stranger who buffed you longest ago makes room.
]]
function ns.NoteFavor(guid, name)
	local settings = Settings()
	if not (settings and settings.windowEnabled) then
		return
	end
	if not (ns.IsPlain(guid) and ns.IsPlain(name)) or not guid or not name or name == "" then
		return
	end

	local favor = favors[guid]
	if favor then
		favor.at = GetTime()
		favor.level = favor.level or ns.GetPlayerLevelByGUID(guid)
	else
		local _, class = GetPlayerInfoByGUID(guid)
		favors[guid] = {
			name = name,
			short = Ambiguate(name, "short"),
			class = ns.IsPlain(class) and class or nil,
			level = ns.GetPlayerLevelByGUID(guid),
			at = GetTime(),
			given = {},
		}
		local count, oldestGUID, oldestAt = 0, nil, nil
		for key, entry in pairs(favors) do
			count = count + 1
			if not oldestAt or entry.at < oldestAt then
				oldestGUID, oldestAt = key, entry.at
			end
		end
		if count > Data.RETURN_FAVOR_MAX then
			favors[oldestGUID] = nil
		end
	end
	ns.RequestReturnFavorRefresh()
end

-- An icon's right-click: that stranger leaves the list.
function ns.DismissFavor(guid)
	favors[guid] = nil
	ns.RequestReturnFavorRefresh()
end

--------------------------------------------------------------------------------
-- Casts From the Window
--------------------------------------------------------------------------------

--[[
    A buff is marked given when your cast from the window goes off, so a
    stranger out of reach once you've buffed them leaves the list as one in
    reach does. An icon's click notes who and what it aimed at; your own cast
    of that spell going off moments later marks it given. A cast that never
    goes off (out of range, out of sight, nobody found by that name) leaves
    the icon. Good to Go's Buff Duty follows its casts the same way
    (Buff-Duty-Cast-Results.lua).
]]
local CAST_WINDOW = 2 -- seconds from the click to the cast going off, with room for lag
local lastCast -- { guid, choiceId, name, at }: the last cast an icon made

-- An icon's PreClick (Return-Favor-Window.lua), on both halves of the click.
function ns.NoteReturnFavorCast(spec)
	lastCast = nil
	if not (spec and spec.guid and spec.choiceId) then
		return
	end
	lastCast = { guid = spec.guid, choiceId = spec.choiceId, name = C_Spell.GetSpellName(spec.spellId), at = GetTime() }
end

-- Diagnostics reads this: the last cast an icon made, or nil when none is waiting to go off.
function ns.GetReturnFavorLastCast()
	return lastCast
end

--[[
    Your cast going off, from Core's UNIT_SPELLCAST_SUCCEEDED handler. Matched
    by name, so whichever rank went off counts.
]]
function ns.OnReturnFavorCastSucceeded(unit, spellID)
	local cast = lastCast
	if not cast or not ns.IsPlain(unit) or unit ~= "player" or not ns.IsPlain(spellID) or not spellID then
		return
	end
	if GetTime() - cast.at > CAST_WINDOW then
		lastCast = nil
		return
	end
	if not cast.name or C_Spell.GetSpellName(spellID) ~= cast.name then
		return
	end
	lastCast = nil
	local favor = favors[cast.guid]
	if favor then
		favor.given[cast.choiceId] = true
		ns.RequestReturnFavorRefresh()
	end
end

--------------------------------------------------------------------------------
-- Switching On and Off
--------------------------------------------------------------------------------

--[[
    Drive-By Buffs' one switch, for the macro and the window alike (its
    ns.FEATURES row). Off, the macro is deleted, the window closes and everyone
    held for either is forgotten; in combat both wait for combat to end.
]]
function ns.SetReturnFavorOn(value)
	ns.SetFeatureOn("buffBack", value)
	if value then
		closedForSession = false
	else
		wipe(favors)
		lastCast = nil
		ns.ForgetBuffBackTarget()
	end
	ns.ReconcileBuffBack()
	ns.RequestReturnFavorRefresh()
end

--------------------------------------------------------------------------------
-- Rows
--------------------------------------------------------------------------------

--[[
    WoW Forever has no realms: a player's first name and surname arrive
    joined like Name-Realm ("Quanah-Starhouse"), and /targetexact needs them
    as players see them, "Quanah Starhouse" (as Buff-Back.lua's macro does).
]]
local REALM_FREE = ns.FLAVOR == "Camelot"

--[[
    /targetexact finds a nearby player by name with no unit token, and a miss
    leaves the old target in place. Clearing first means a miss leaves nothing
    targeted, so [help] stops the cast instead of falling through to whoever
    you had targeted or to yourself. Leaving the found player targeted is
    deliberate: it is how the window sees the buff land and drops the icon.
    Good to Go's Buff Duty casts the same way.
]]
local function TargetMacro(name, castText)
	if REALM_FREE then
		name = name:gsub("%-", " ")
	end
	return "/cleartarget\n/targetexact " .. name .. "\n/cast [help] " .. castText
end

-- Good to Go's BuffDuty.Wants and SingleIcon in one: whether a player of this class and level takes this buff.
local function Wants(spellId, class, level)
	return ns.BuffSuitsClass(spellId, class) and ns.CanTakeBuff(spellId, level)
end

-- One icon: the rank their level can take, cast by `macrotext`.
local function Icon(spellId, level, guid, short, macro)
	local rankId = ns.GetBuffRankForLevel(spellId, level)
	local castText = ns.GetBuffCastText(spellId, level)
	return {
		spellId = rankId,
		choiceId = spellId,
		castText = castText,
		macrotext = macro(castText),
		guid = guid,
		targetName = short,
	}
end

--[[
    Good to Go's BuffDuty.CanBuff and IsOutsider, less the group check: a
    living, connected player you can help, other than you.
]]
local function CanBuffTarget()
	return Yes(UnitExists("target"))
		and Yes(UnitIsPlayer("target"))
		and Yes(UnitIsConnected("target"))
		and not Yes(UnitIsDeadOrGhost("target"))
		and not Yes(UnitIsUnit("target", "player"))
		and Yes(UnitCanAssist("player", "target"))
end

-- Your target holds "target" for as long as they are targeted, so its icons cast straight at it, as Good to Go's do.
local function CastAtTarget(castText)
	return "/cast [help] " .. castText
end

--[[
    Your target's row, as Good to Go's TargetSection: the buffs they're
    missing, read live. A stranger listed for their buff is claimed here, and
    what they wear is marked given on their favor too. Nil when your target
    isn't a player you can buff, or wears everything on offer.
]]
local function TargetRow(offered)
	if not CanBuffTarget() then
		return nil
	end
	local guid = UnitGUID("target")
	local short = GetUnitName("target", false)
	if not (ns.IsPlain(guid) and ns.IsPlain(short)) or not guid or not short then
		return nil
	end
	local _, class = UnitClass("target")
	class = ns.IsPlain(class) and class or nil
	local level = UnitLevel("target")
	level = ns.IsPlain(level) and level and level > 0 and level or nil
	local favor = favors[guid]
	local icons = {}
	for _, spellId in ipairs(ns.OrderBuffsForClass(offered, class)) do
		if Wants(spellId, class, level) then
			if ns.UnitHasBuff("target", spellId) then
				if favor then
					favor.given[spellId] = true
				end
			else
				local icon = Icon(spellId, level, guid, short, CastAtTarget)
				-- The row follows your target, so its icons have no Right-Click to take them off.
				icon.isTarget = true
				icons[#icons + 1] = icon
			end
		end
	end
	if #icons == 0 then
		return nil, guid
	end
	return { guid = guid, short = short, class = class, at = math.huge, isTarget = true, icons = icons }, guid
end

--[[
    The rows the window draws: your target first, then the strangers who
    buffed you, most recent first. Each row { guid, short, class, icons },
    each icon { spellId, castText, macrotext, guid, targetName }. A stranger
    out of their time, or who joined your group, is forgotten. While one is
    in reach (your focus or mouseover), a buff they already wear is marked
    given; out of reach, only what was marked stays given, a cast of yours
    from the window included (ns.OnReturnFavorCastSucceeded). A stranger with
    every buff that suits them given is forgotten: the favor is returned.
]]
function ns.BuildReturnFavorRows()
	local settings = Settings()
	local rows = {}
	if not settings then
		return rows
	end
	local offered = ns.GetReturnFavorBuffs()
	local targetRow, targetGUID = TargetRow(offered)
	if targetRow then
		rows[#rows + 1] = targetRow
	end
	local now, keep = GetTime(), settings.seconds
	for guid, favor in pairs(favors) do
		local unit = ns.GetUnitByGUID(guid)
		if now - favor.at > keep then
			favors[guid] = nil
		elseif unit and (Yes(UnitInParty(unit)) or Yes(UnitInRaid(unit))) then
			favors[guid] = nil
		elseif guid ~= targetGUID then
			if unit and not favor.level then
				favor.level = ns.GetPlayerLevelByGUID(guid)
			end
			local function Macro(castText)
				return TargetMacro(favor.name, castText)
			end
			local icons = {}
			for _, spellId in ipairs(ns.OrderBuffsForClass(offered, favor.class)) do
				if Wants(spellId, favor.class, favor.level) then
					if not favor.given[spellId] and ns.UnitHasBuff(unit, spellId) then
						favor.given[spellId] = true
					end
					if not favor.given[spellId] then
						icons[#icons + 1] = Icon(spellId, favor.level, guid, favor.short, Macro)
					end
				end
			end
			if #icons > 0 then
				rows[#rows + 1] =
					{ guid = guid, short = favor.short, class = favor.class, at = favor.at, icons = icons }
			elseif #offered > 0 then
				favors[guid] = nil
			end
		end
	end
	table.sort(rows, function(a, b)
		return a.at > b.at
	end)
	return rows
end

--------------------------------------------------------------------------------
-- Drive-By Buffs Macro
--------------------------------------------------------------------------------

-- Every slot an action bar can hold, on every client.
local ACTION_SLOTS = 180

-- Whether the Drive-By Buffs macro sits on any action bar slot.
function ns.IsReturnBuffMacroOnBars()
	for slot = 1, ACTION_SLOTS do
		local kind = GetActionInfo(slot)
		if kind == "macro" and GetActionText(slot) == Data.BUFF_BACK_MACRO then
			return true
		end
	end
	return false
end

-- Whether the window and the mini-map menu show Put Drive-By Buffs on Your Bars: until it's on one, while Show Macro Reminder is on.
function ns.ShowsReturnBuffMacroRow()
	local settings = Settings()
	return settings and settings.macroReminder and not ns.IsReturnBuffMacroOnBars() or false
end

--[[
    Put Drive-By Buffs on Your Bars, as Good to Go's Put Buff Duty on Your
    Bars: puts the macro on the cursor for a bar, making it first if it's
    missing. Macros can't be picked up in combat, so a click then does nothing.
]]
function ns.PickUpReturnBuffMacro()
	if InCombatLockdown() then
		return
	end
	local index = GetMacroIndexByName(Data.BUFF_BACK_MACRO)
	if index == 0 then
		ns.ReconcileBuffBack()
		index = GetMacroIndexByName(Data.BUFF_BACK_MACRO)
	end
	if index == 0 then
		if ns.IsBuffBackBlockedByMacroCap() then
			ns:PrintMessage(L["RETURN_BUFF_NO_MACRO_ROOM"]:format(Data.MAX_GLOBAL_MACROS, Data.BUFF_BACK_MACRO))
		end
		return
	end
	PickupMacro(index)
end
