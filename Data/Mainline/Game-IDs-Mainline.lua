local _, ns = ...

-- [constant] = spell id, -- Spell Name
ns.GAME_IDS = {
	SAMPLE_BUFF_SPELL_ID = 1459, -- Arcane Intellect
	SAMPLE_GOOD_NEWS_SPELL_ID = 10060, -- Power Infusion
}

-- { texture file ID, button it starts on }, -- Icon File Name
ns.THANK_YOU_MACRO_ICONS = {
	{ 135453, 2 }, -- inv_valentinescard01
	{ 134141, 3 }, -- inv_misc_gift_02
	{ 134927, 4 }, -- inv_rosebouquet01
	{ 133783, 5 }, -- inv_misc_celebrationcake_01
	{ 135767 }, -- spell_brokenheart
	{ 133939 }, -- inv_misc_flower_02
	{ 135263 }, -- inv_summerfest_fireflower
	{ 133196 }, -- inv_holiday_beerfestpretzel01
	{ 133201 }, -- inv_holiday_brewfestbuff_01
	{ 134505 }, -- inv_misc_toy_01
	{ 135448 }, -- inv_valentinepinkrocket
	{ 132387 }, -- inv_ammo_snowball
	{ 133785 }, -- inv_misc_coin_02
	{ 134237 }, -- inv_misc_key_03
	{ 133471 }, -- inv_letter_15
	{ 134481 }, -- inv_misc_ticket_darkmoon_01
	{ 134333 }, -- inv_misc_orb_01
	{ 133730 }, -- inv_misc_bone_humanskull_01
	{ 134153 }, -- inv_misc_head_dragon_01
	{ 132834 }, -- inv_egg_03
}

-- [class token] = { { rank spell ids, lowest first, covers, situational, manaOnly, noCasters, exclusive }, -- Spell Name }
ns.RETURN_BUFF_SPELLS = {
	DRUID = {
		{ 1126 }, -- Mark of the Wild
	},
	EVOKER = {
		{ 364342 }, -- Blessing of the Bronze
	},
	MAGE = {
		{ 1459 }, -- Arcane Intellect
	},
	PRIEST = {
		{ 21562 }, -- Power Word: Fortitude
	},
	SHAMAN = {
		{ 462854 }, -- Skyfury
		{ 974, situational = true }, -- Earth Shield
		{ 546, situational = true }, -- Water Walking
	},
	WARLOCK = {
		{ 5697, situational = true }, -- Unending Breath
	},
	WARRIOR = {
		{ 6673 }, -- Battle Shout
	},
}

-- [spell id] = { debuff types it removes }, -- Spell Name
ns.CURE_SPELLS = {}

--[[
How We Got the Data

Last Validated
	2026-12-18, wago.tools, Retail 12.1.7.71535

Notes
	- Spell IDs that feature code needs by name rather than from a list: the sample spells the options panels use for their preview messages.
	- THANK_YOU_MACRO_ICONS are the icons a Thank You Button macro can wear (Options/Options-Thank-You-Button.lua): bold, distinct item art nobody keeps on a bar, so a Thank You macro stands out. Each is a texture file ID present under the same ID on Classic Era, TBC Anniversary, WoW Forever and Retail. The client gives an icon no name, so the Icon dropdown shows each one as its picture alone, in this order. The second field is the button that starts on it, so buttons 2 through 5 each start on their own icon.
	- RETURN_BUFF_SPELLS are the everyday buffs each class can cast back with Drive-By Buffs (Features/Buff-Back.lua), beside that class's Good News buffs. One row is one buff: its rank IDs, lowest learn level first, named after the first. The macro casts by name, and on clients with ranks picks the rank the last buffer's level can take (ns.GetBuffBackRank). Only IDs this client's SpellName holds are listed, and a class with none has no entry.
	- After the IDs come Good to Go's Buff Duty marks, read in Features/Buff-Back.lua: situational starts a buff unticked under Buffs to Offer (Earth Shield, Water Walking, Unending Breath). No row here needs the other marks older clients' files use (covers, manaOnly, noCasters, exclusive).
	- CURE_SPELLS is empty here: Dispels & Cures matches cure casts only on WoW Forever (ns.DISPELS_FROM_CASTS in Features/Core.lua).
	- This client has no ranks, so each buff is one ID. The raid buffs are each class's own: Battle Shout, Skyfury and Blessing of the Bronze sit on their class's skill line, and Earth Shield is a shaman talent (TraitDefinition). The Paladin blessings, Monk legacies and Dark Intent of older clients aren't in this client's SpellName, so Paladin and Monk have no entry. Blessing of the Bronze's per-class auras (381748 and others) are what it leaves on you, never cast, so only the cast 364342 is listed.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/ManifestInterfaceData?build=12.1.7.71535
	https://wago.tools/db2/SpellName?build=12.1.7.71535
	https://wago.tools/db2/SpellMisc?build=12.1.7.71535
	https://wago.tools/db2/SkillLineAbility?build=12.1.7.71535
	https://wago.tools/db2/SkillLine?build=12.1.7.71535
	https://wago.tools/db2/TraitDefinition?build=12.1.7.71535
	https://wago.tools/db2/SpellCastingRequirements?build=12.1.7.71535
	https://wago.tools/db2/SpellEquippedItems?build=12.1.7.71535

QuestieDB
	None.
]]
