local _, ns = ...
local Data = ns.Data

--[[
    The Drive-By Buffs macro: an account-wide macro, "- Drive-By Buffs", that
    casts one of your own buffs on the player outside your group who just buffed
    you, or on your own target when nobody has lately (Live). It sits in
    the account's macros, like the Thank You macros, so it never takes one of a
    character's own slots; whichever character logs in rewrites it with its own
    buff and target (ns.ReconcileMacros runs at login). Praise names
    that player as each stranger's buff lands; the macro is rewritten to aim at
    them, out of combat only, since the game refuses macro edits in combat. An
    edit held back by combat goes through when it ends.

    The buffs on offer are this class's in ns.RETURN_BUFF_SPELLS and its Good
    News rows that leave a buff, those this character knows and has left
    ticked under Buffs to Offer (ns.GetReturnFavorBuffs). The macro picks one
    per buffer, as Good to Go's Buff Duty would: the first that suits their
    class and level and that they aren't already wearing, the buffs made for
    their class first (ns.PickBuffFor, ns.OrderBuffsForClass). It
    casts by name: your highest rank, or, on clients with ranks, the rank the
    level of whoever it aims at can take: the last buffer while they're live,
    otherwise your target (ns.GetBuffBackRank). The options panel is
    Drive-By Buffs, a panel of its own beside Give Thanks
    (Options/Options-Return-Buff.lua).
]]

local pending = false

local function Settings()
	return ns.db and ns.db.profile.buffBack
end

local function Knows(spellIds)
	for _, spellId in ipairs(spellIds) do
		if IsPlayerSpell(spellId) then
			return true
		end
	end
	return false
end

-- Each offered buff's rank IDs, keyed by the ID it is offered under; filled by ns.GetBuffBackChoices.
local ranksByChoice = {}
--[[
    Each offered buff's marks from the data (Data.CASTER_CLASSES' comment), and
    `ids`: every spell ID that counts as wearing it, each rank's and each
    party-wide version's.
]]
local traitsByChoice = {}
-- Exclusive family ("BLESSING") -> every spell ID of every buff in it, this class's; filled by ns.GetBuffBackChoices.
local familyIds = {}

-- Every ID in a list, as a set, added to `set` when given.
local function AddIds(set, ids)
	set = set or {}
	for _, id in ipairs(ids or {}) do
		set[id] = true
	end
	return set
end

--[[
    The buffs this character can cast with the macro: spell ID → "|T icon|t
    Name", and their order by name. Read fresh each time: a character learns
    spells as it levels. ns.RETURN_BUFF_SPELLS holds the everyday buffs
    (Mark of the Wild, Fortitude); the class's Good News buffs add the rest
    (Power Infusion, Fear Ward), each one situational. One entry per name,
    since the macro casts by name. A party-wide version (Gift of the Wild) is
    no entry of its own: wearing it counts as wearing the buff it covers.
]]
function ns.GetBuffBackChoices()
	local values, sorting, named = {}, {}, {}
	local function Add(ranks, traits)
		local spellId = ranks[1]
		local name = C_Spell.GetSpellName(spellId)
		if name and not named[name] then
			named[name] = true
			local icon = C_Spell.GetSpellTexture(spellId)
			values[spellId] = (icon and ("|T" .. icon .. ":16|t ") or "") .. name
			sorting[#sorting + 1] = spellId
			ranksByChoice[spellId] = ranks
			traitsByChoice[spellId] = traits
		end
	end

	local _, class = UnitClass("player")
	local rows = ns.RETURN_BUFF_SPELLS[class] or {}
	local coverIds, familyOf = {}, {}
	wipe(familyIds)
	-- Each buff's IDs with every rank of the party-wide versions that cover it, keyed by the buff's first data ID.
	for _, ranks in ipairs(rows) do
		familyOf[ranks[1]] = ranks.exclusive
		if ranks.covers then
			coverIds[ranks.covers] = AddIds(coverIds[ranks.covers], ranks)
		end
	end
	-- Every ID in each exclusive family, a Greater version under the family of the buff it covers.
	for _, ranks in ipairs(rows) do
		local family = ranks.exclusive or (ranks.covers and familyOf[ranks.covers])
		if family then
			familyIds[family] = AddIds(familyIds[family], ranks)
		end
	end
	for _, ranks in ipairs(rows) do
		local known = {}
		for _, spellId in ipairs(ranks) do
			if C_Spell.DoesSpellExist(spellId) and IsPlayerSpell(spellId) then
				known[#known + 1] = spellId
			end
		end
		if known[1] and not ranks.covers then
			local ids = AddIds(nil, ranks)
			for id in pairs(coverIds[ranks[1]] or {}) do
				ids[id] = true
			end
			Add(known, {
				manaOnly = ranks.manaOnly,
				noCasters = ranks.noCasters,
				situational = ranks.situational,
				exclusive = ranks.exclusive,
				ids = ids,
			})
		end
	end
	-- A Good News buff's aura can carry an ID of its own (watchedIds), so both count.
	for _, info in ipairs(ns.GetGoodNewsRows()) do
		local row = info.row
		if row.class == class and row.detect == Data.GOOD_NEWS_DETECT.AURA and Knows(info.spellIds) then
			Add(info.spellIds, { situational = true, ids = AddIds(AddIds(nil, info.spellIds), info.watchedIds) })
		end
	end
	table.sort(sorting, function(a, b)
		return C_Spell.GetSpellName(a) < C_Spell.GetSpellName(b)
	end)
	return values, sorting
end

-- Whether a buff starts unticked under Buffs to Offer: Good to Go leaves it off until asked (Water Walking, Blessing of Protection).
function ns.IsBuffSituational(spellId)
	local traits = traitsByChoice[spellId]
	return traits and traits.situational or false
end

-- Whether a buff is worth casting on a player of this class: no Wisdom on a Warrior, no Might on a Mage. Any buff suits an unknown class.
function ns.BuffSuitsClass(spellId, class)
	local traits = traitsByChoice[spellId]
	if not (traits and class) then
		return true
	end
	if traits.manaOnly and Data.NO_MANA_CLASSES[class] then
		return false
	end
	if traits.noCasters and Data.CASTER_CLASSES[class] then
		return false
	end
	return true
end

--[[
    The buffs in the order a player of this class is offered them: first those
    made for some classes only (manaOnly, noCasters) that suit theirs, so a
    Warrior gets Might and a Mage Wisdom before Kings; then the rest. Each part
    keeps the order it came in. An unknown class keeps the order unchanged,
    since a buff made for some classes may be wasted on them.
]]
function ns.OrderBuffsForClass(spellIds, class)
	if not class then
		return spellIds
	end
	local first, rest = {}, {}
	for _, spellId in ipairs(spellIds) do
		local traits = traitsByChoice[spellId]
		local tailored = traits and (traits.manaOnly or traits.noCasters)
		if tailored and ns.BuffSuitsClass(spellId, class) then
			first[#first + 1] = spellId
		else
			rest[#rest + 1] = spellId
		end
	end
	for _, spellId in ipairs(rest) do
		first[#first + 1] = spellId
	end
	return first
end

--[[
    Whether a unit wears this buff, or a party-wide version of it, from
    anyone. By spell ID, every rank's, since rank names differ within some
    locales. Nothing is read while auras are secret (WoW Forever, in combat).
]]
function ns.UnitWearsBuff(unit, spellId)
	if not unit or ns.AreAurasSecret() then
		return false
	end
	local traits = traitsByChoice[spellId]
	local ids = traits and traits.ids or { [spellId] = true }
	for index = 1, 40 do
		local aura = C_UnitAuras.GetBuffDataByIndex(unit, index, "HELPFUL")
		if not aura then
			return false
		end
		if ns.IsPlain(aura.spellId) and ids[aura.spellId] then
			return true
		end
	end
	return false
end

--[[
    Good to Go's exclusive rule (BuffDuty.Has): whether the unit wears ANOTHER
    buff of yours from this buff's family, so casting it would only replace
    yours (a Paladin keeps one blessing on a player). Read from who cast each
    buff, which the game shows out of combat, WoW Forever included.
]]
local function HoldsMyOther(unit, spellId)
	local traits = traitsByChoice[spellId]
	local family = traits and traits.exclusive and familyIds[traits.exclusive]
	if not (family and unit) or ns.AreAurasSecret() then
		return false
	end
	local own = traits.ids or { [spellId] = true }
	for index = 1, 40 do
		local aura = C_UnitAuras.GetBuffDataByIndex(unit, index, "HELPFUL")
		if not aura then
			return false
		end
		local id, source = aura.spellId, aura.sourceUnit
		if ns.IsPlain(id) and family[id] and not own[id] and ns.IsPlain(source) and source == "player" then
			return true
		end
	end
	return false
end

-- Whether a unit counts as having a buff: they wear it, or another of yours that it would only replace.
function ns.UnitHasBuff(unit, spellId)
	return ns.UnitWearsBuff(unit, spellId) or HoldsMyOther(unit, spellId)
end

--[[
    The buff the macro casts on a player: the first ticked under Buffs to
    Offer, in their class's order (ns.OrderBuffsForClass), that suits their
    class and level and that they don't have, where
    `unit` lets TFTB see them. With none that fits, the first that suits them,
    then the first ticked at all, for the panel to show. The second return is
    true when there's nothing to give them: TFTB can see they have every buff
    that suits them, or none suits them at all. Nil while nothing is ticked or
    known.
]]
function ns.PickBuffFor(class, level, unit)
	local offered = ns.OrderBuffsForClass(ns.GetReturnFavorBuffs(), class)
	local suited
	for _, spellId in ipairs(offered) do
		if ns.BuffSuitsClass(spellId, class) and ns.CanTakeBuff(spellId, level) then
			if not ns.UnitHasBuff(unit, spellId) then
				return spellId, false
			end
			suited = suited or spellId
		end
	end
	local readable = unit and not ns.AreAurasSecret()
	return suited or offered[1], (readable or not suited) and offered[1] ~= nil
end

--[[
    The macro aims at the last buffer only for the Drive-By Buffs window's
    keep time (20 to 60 seconds) after their buff, this session; after that,
    or after a reload, it casts on your own target and never changes it.
]]
local buffedAt
local UnitOf -- below, with LevelOf

local function Live()
	local char = ns.db and ns.db.char
	local keep = ns.db and ns.db.profile.returnFavor.seconds
	return char and char.buffBackTarget and buffedAt and keep and GetTime() - buffedAt <= keep or false
end

-- Your target's class and level while it's a player, for the macro's pick and rank when nobody is aimed at.
local function TargetInfo()
	if not (UnitExists("target") and UnitIsPlayer("target")) then
		return nil, nil
	end
	local _, class = UnitClass("target")
	local level = UnitLevel("target")
	class = ns.IsPlain(class) and class or nil
	level = ns.IsPlain(level) and level and level > 0 and level or nil
	return class, level
end

-- Your target, for reading their buffs: a player or NPC you can help.
local function HelpTarget()
	local can = UnitCanAssist("player", "target")
	return ns.IsPlain(can) and can and "target" or nil
end

--[[
    The buff the macro casts now, and at whom: "buffer" while the last buffer
    is live and still missing one, "target" for your own target, and "done"
    when TFTB can see your target already has everything that suits them, so
    the macro casts nothing (no buff spammed on a player who has them all).
    Nil while this character has no buff ticked or known.
]]
local function PickedSpell()
	if not ns.db then
		return nil
	end
	if Live() then
		local char = ns.db.char
		local spellId, covered = ns.PickBuffFor(
			char.buffBackTargetClass or nil,
			char.buffBackTargetLevel or nil,
			UnitOf(char.buffBackTargetGUID)
		)
		if spellId and not covered then
			return spellId, "buffer"
		end
	end
	local class, level = TargetInfo()
	local spellId, covered = ns.PickBuffFor(class, level, HelpTarget())
	return spellId, covered and "done" or "target"
end

function ns.GetBuffBackPick()
	return (PickedSpell())
end

-- The level the macro's rank is picked for: the last buffer's while aimed at them, otherwise your target's.
local function AimLevel(aim)
	if aim == "buffer" then
		return ns.db.char.buffBackTargetLevel or nil
	end
	local _, level = TargetInfo()
	return level
end

--[[
    The rank of a buff a player at a given level can take, as the spell ID and
    the rank text a cast adds ("Rank 2"), or no text for your highest rank.
    A rank lands only on a player no more than Data.RETURN_BUFF_RANK_GAP levels
    below the level it's learned at, on Wrath and earlier; later clients have
    no ranks. Without the player's level it's your highest rank, and a player
    too low for every rank gets the lowest, so the game says why it failed.
]]
local HAS_RANK_GAP = (ns.EXPANSION or 1) <= 3

-- The same pick for a player at `level` (false or nil when unknown): the Drive-By Buffs window's icons ask it per stranger.
function ns.GetBuffRankForLevel(spellId, level)
	local name = C_Spell.GetSpellName(spellId)
	if not (name and HAS_RANK_GAP and level and C_Spell.GetSpellLevelLearned) then
		return spellId, nil
	end
	local ranks = {}
	for _, id in ipairs(ranksByChoice[spellId] or { spellId }) do
		if IsPlayerSpell(id) and C_Spell.GetSpellName(id) == name then
			local learned = C_Spell.GetSpellLevelLearned(id)
			if learned and learned > 0 then
				ranks[#ranks + 1] = { id = id, level = learned }
			end
		end
	end
	if #ranks == 0 then
		return spellId, nil
	end
	table.sort(ranks, function(a, b)
		return a.level > b.level
	end)
	-- Good to Go's BuffDuty.RankFor: the highest rank they can take, or none when even the lowest is too high.
	local pick, tooLow = ranks[#ranks], true
	for _, rank in ipairs(ranks) do
		if level >= rank.level - Data.RETURN_BUFF_RANK_GAP then
			pick, tooLow = rank, false
			break
		end
	end
	if pick == ranks[1] then
		return pick.id, nil, tooLow
	end
	local text = C_Spell.GetSpellSubtext(pick.id)
	return pick.id, (text and text ~= "") and text or nil, tooLow
end

-- Whether a player at `level` can take any rank of a buff; true when their level is unknown or the client has no ranks.
function ns.CanTakeBuff(spellId, level)
	local _, _, tooLow = ns.GetBuffRankForLevel(spellId, level)
	return not tooLow
end

function ns.GetBuffBackRank(spellId)
	local _, aim = PickedSpell()
	return ns.GetBuffRankForLevel(spellId, AimLevel(aim))
end

--[[
    What a cast types for a player at `level`: "Power Word: Fortitude(Rank 2)",
    or the bare name for your highest.
]]
function ns.GetBuffCastText(spellId, level)
	local _, rankText = ns.GetBuffRankForLevel(spellId, level)
	local name = C_Spell.GetSpellName(spellId)
	return rankText and (name .. "(" .. rankText .. ")") or name
end

-- What the macro types to cast the picked buff, at the level it's aimed at.
local function CastText(spellId, aim)
	return ns.GetBuffCastText(spellId, AimLevel(aim))
end

--[[
    Just after a stranger buffs you, targets them by name and casts, as the
    Drive-By Buffs window's icons and Good to Go's Buff Duty do: clearing
    first means a miss leaves nothing targeted, so [help] stops the cast
    instead of landing on whoever you had targeted. A [target=Name] condition
    would be shorter, but the game resolves a name there only for a party or
    raid member, and a stranger is neither. While you have them targeted
    already, or nobody has buffed you lately, a plain cast on your target that
    leaves your target alone.

    WoW Forever has no realms: the game hands back a player's first name and
    surname as two halves, which arrive here joined like Name-Realm
    ("Quanah-Starhouse"). /targetexact needs the name as players see it,
    "Quanah Starhouse", so the hyphen goes back to a space there.
]]
local REALM_FREE = ns.FLAVOR == "Camelot"

-- Whether you have the last buffer targeted already; your target changing rebuilds the macro (out of combat).
local function TargetingThem()
	local guid = ns.db.char.buffBackTargetGUID
	local current = UnitGUID("target")
	return guid and ns.IsPlain(current) and current == guid or false
end

local function MacroBody(castText, aim)
	-- Your target has every buff that suits them: pressing it does nothing until that changes.
	if aim == "done" then
		return "/stopmacro"
	end
	local target = ns.db.char.buffBackTarget
	if aim ~= "buffer" or TargetingThem() then
		return "/cast " .. castText
	end
	if REALM_FREE then
		target = target:gsub("%-", " ")
	end
	return "/cleartarget\n/targetexact " .. target .. "\n/cast [help] " .. castText
end

-- Diagnostics: the body the macro should hold now and whom it aims at, or nil while there's nothing to cast.
function ns.GetBuffBackExpectedMacro()
	local spellId, aim = PickedSpell()
	if not spellId then
		return nil
	end
	return MacroBody(CastText(spellId, aim), aim), aim
end

--[[
    MIGRATION (remove after 2027-01-31): the macro was named "- Return Buff".
    The account's copy is renamed where it is, so it stays on players' bars; a
    spare one beside a macro already under the new name goes, as does a
    character's own copy. Returns the renamed macro's index, or nil.
]]
local OLD_MACRO = "- Return Buff"

local function RenameOldMacro()
	local index = GetMacroIndexByName(OLD_MACRO)
	if index > Data.MAX_GLOBAL_MACROS then
		DeleteMacro(index)
		index = GetMacroIndexByName(OLD_MACRO)
	end
	if index == 0 or index > Data.MAX_GLOBAL_MACROS then
		return nil
	end
	local renamed = GetMacroIndexByName(Data.BUFF_BACK_MACRO)
	if renamed > 0 and renamed <= Data.MAX_GLOBAL_MACROS then
		DeleteMacro(index)
		return nil
	end
	-- nil keeps the icon and body; the list is sorted by name, so the macro's index can move.
	return EditMacro(index, Data.BUFF_BACK_MACRO, nil, nil)
end

--[[
    Bring the macro in line with the settings: create it while switched on and
    a buff is ticked, aim it at the last buffer, and delete it when switched
    off. In combat it waits for PLAYER_REGEN_ENABLED.
]]
function ns.ReconcileBuffBack()
	local settings = Settings()
	if not settings then
		return
	end
	if InCombatLockdown() then
		pending = true
		return
	end
	pending = false

	-- MIGRATION (remove after 2027-01-31): RenameOldMacro, leaving the lookup by name.
	local index = RenameOldMacro() or GetMacroIndexByName(Data.BUFF_BACK_MACRO)
	-- A per-character macro with this name is deleted, so only the account-wide one remains.
	if index > Data.MAX_GLOBAL_MACROS then
		DeleteMacro(index)
		index = 0
	end
	--[[
	    A character with no buff to cast (a Warrior) leaves the macro as the last
	    one wrote it: deleting it would take it off every character's bars.
	]]
	local spellId, aim
	if settings.enabled then
		spellId, aim = PickedSpell()
	end
	if not spellId then
		if not settings.enabled and index > 0 then
			DeleteMacro(index)
		end
		return
	end

	local body = MacroBody(CastText(spellId, aim), aim)
	-- It wears the picked buff's icon, as Good to Go's Buff Duty shows the spell it would cast.
	local icon = C_Spell.GetSpellTexture(spellId) or Data.THANK_YOU_DEFAULT_ICON
	if index == 0 then
		if GetNumMacros() < Data.MAX_GLOBAL_MACROS then
			CreateMacro(Data.BUFF_BACK_MACRO, icon, body, nil)
		end
	elseif GetMacroBody(index) ~= body or select(2, GetMacroInfo(index)) ~= icon then
		EditMacro(index, nil, icon, body)
	end
end

--[[
    A unit token for the player with this GUID: you, a group member, your
    target, focus or mouseover, or a nameplate. Nil when none shows them.
]]
function UnitOf(guid)
	if not guid or not ns.IsPlain(guid) then
		return nil
	end
	local unit = ns.GetUnitByGUID(guid)
	if not unit then
		for i = 1, 40 do
			local plate = "nameplate" .. i
			if UnitExists(plate) and ns.UnitHasGUID(plate, guid) then
				unit = plate
				break
			end
		end
	end
	return unit
end

-- That player's level, or nil when no unit shows them or the game keeps it secret (WoW Forever, in combat).
local function LevelOf(guid)
	local unit = UnitOf(guid)
	local level = unit and UnitLevel(unit)
	if level and ns.IsPlain(level) and level > 0 then
		return level
	end
	return nil
end
ns.GetPlayerLevelByGUID = LevelOf

-- The class token of the player with this GUID, or nil when the game keeps it secret or doesn't know them.
local function ClassOf(guid)
	if not guid or not ns.IsPlain(guid) then
		return nil
	end
	local class = select(2, GetPlayerInfoByGUID(guid))
	if class and ns.IsPlain(class) then
		return class
	end
	return nil
end

--[[
    Praise's hook: the stranger who just buffed you becomes the macro's
    target, at their level, with the buff picked for them: their class, and
    what they already wear while TFTB can see them.
]]
function ns.SetBuffBackTarget(name, guid)
	if not ns.db or not ns.IsPlain(name) or not name or name == "" then
		return
	end
	local level = LevelOf(guid) or false
	local class = ClassOf(guid) or false
	local spellId = ns.PickBuffFor(class or nil, level or nil, UnitOf(guid)) or false
	local char = ns.db.char
	guid = ns.IsPlain(guid) and guid or false
	local wasLive = Live()
	buffedAt = GetTime()
	-- Once their keep time runs out the macro goes back to a plain cast on your target.
	C_Timer.After(ns.db.profile.returnFavor.seconds + 1, function()
		if ns.IsFeatureOn("buffBack") and not Live() then
			ns.ReconcileBuffBack()
		end
	end)
	if
		wasLive
		and char.buffBackTarget == name
		and char.buffBackTargetLevel == level
		and char.buffBackTargetClass == class
		and char.buffBackSpell == spellId
		and char.buffBackTargetGUID == guid
	then
		return
	end
	char.buffBackTarget, char.buffBackTargetLevel, char.buffBackTargetClass = name, level, class
	char.buffBackTargetGUID = guid
	char.buffBackSpell = spellId
	local settings = Settings()
	if settings and settings.enabled then
		ns.ReconcileBuffBack()
	end
end

-- Drive-By Buffs switched off: whoever buffed you last is forgotten, so the macro doesn't start out aimed at them.
function ns.ForgetBuffBackTarget()
	buffedAt = nil
end

--[[
    True while Drive-By Buffs is on with a buff ticked under Buffs to Offer but its macro is missing
    because the account's macro slots are full, so the panel can say so
    instead of leaving Pick Up Macro gray with no reason.
]]
function ns.IsBuffBackBlockedByMacroCap()
	local settings = Settings()
	if not (settings and settings.enabled) or GetMacroIndexByName(Data.BUFF_BACK_MACRO) > 0 then
		return false
	end
	return #ns.GetReturnFavorBuffs() > 0 and GetNumMacros() >= Data.MAX_GLOBAL_MACROS
end

-- The player the macro aims at, or nil while nobody has buffed this character lately.
function ns.GetBuffBackTarget()
	return Live() and ns.db.char.buffBackTarget or nil
end

-- That player's level when their buff landed, or nil when TFTB couldn't see it.
function ns.GetBuffBackTargetLevel()
	return Live() and ns.db.char.buffBackTargetLevel or nil
end

-- That player's class token, or nil when TFTB couldn't see it.
function ns.GetBuffBackTargetClass()
	return Live() and ns.db.char.buffBackTargetClass or nil
end

-- Core's PLAYER_REGEN_ENABLED handler: a macro edit held back by combat goes through.
function ns.OnBuffBackCombatEnd()
	if pending then
		ns.ReconcileBuffBack()
	end
end

--[[
    A new target, or a buff landing on or leaving them, rebuilds the macro
    (out of combat): the next buff they're missing, nothing once they have
    them all, and no retargeting while they're the last buffer (MacroBody).
    Core's PLAYER_TARGET_CHANGED and target UNIT_AURA handler calls it.
]]
function ns.OnBuffBackTargetChanged()
	local settings = Settings()
	if settings and settings.enabled then
		ns.ReconcileBuffBack()
	end
end
