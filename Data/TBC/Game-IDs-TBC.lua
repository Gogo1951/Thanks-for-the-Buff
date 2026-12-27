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
		{ 1126, 5232, 6756, 5234, 8907, 9884, 9885, 26990 }, -- Mark of the Wild
		{ 21849, 21850, 26991, covers = 1126 }, -- Gift of the Wild
		{ 467, 782, 1075, 8914, 9756, 9910, 26992, situational = true }, -- Thorns
	},
	MAGE = {
		{ 1459, 1460, 1461, 10156, 10157, 27126, manaOnly = true }, -- Arcane Intellect
		{ 23028, 27127, covers = 1459 }, -- Arcane Brilliance
	},
	PALADIN = {
		{ 19740, 19834, 19835, 19836, 19837, 19838, 25291, 27140, noCasters = true, exclusive = "BLESSING" }, -- Blessing of Might
		{ 19742, 19850, 19852, 19853, 19854, 25290, 27142, manaOnly = true, exclusive = "BLESSING" }, -- Blessing of Wisdom
		{ 20217, exclusive = "BLESSING" }, -- Blessing of Kings
		{ 1038, situational = true, exclusive = "BLESSING" }, -- Blessing of Salvation
		{ 19977, 19978, 19979, 27144, situational = true, exclusive = "BLESSING" }, -- Blessing of Light
		{ 20911, 20912, 20913, 20914, 27168, situational = true, exclusive = "BLESSING" }, -- Blessing of Sanctuary
		{ 25782, 25916, 27141, covers = 19740 }, -- Greater Blessing of Might
		{ 25894, 25918, 27143, covers = 19742 }, -- Greater Blessing of Wisdom
		{ 25898, covers = 20217 }, -- Greater Blessing of Kings
		{ 25895, covers = 1038 }, -- Greater Blessing of Salvation
		{ 25890, 27145, covers = 19977 }, -- Greater Blessing of Light
		{ 25899, 27169, covers = 20911 }, -- Greater Blessing of Sanctuary
	},
	PRIEST = {
		{ 1243, 1244, 1245, 2791, 10937, 10938, 25389 }, -- Power Word: Fortitude
		{ 21562, 21564, 25392, covers = 1243 }, -- Prayer of Fortitude
		{ 14752, 14818, 14819, 27841, 25312, manaOnly = true }, -- Divine Spirit
		{ 27681, 32999, covers = 14752 }, -- Prayer of Spirit
		{ 976, 10957, 10958, 25433, situational = true }, -- Shadow Protection
		{ 27683, 39374, covers = 976 }, -- Prayer of Shadow Protection
	},
	SHAMAN = {
		{ 974, 32593, 32594, situational = true }, -- Earth Shield
		{ 131, situational = true }, -- Water Breathing
		{ 546, situational = true }, -- Water Walking
	},
	WARLOCK = {
		{ 5697, situational = true }, -- Unending Breath
		{ 132, situational = true }, -- Detect Invisibility
	},
}

-- [spell id] = { debuff types it removes }, -- Spell Name
ns.CURE_SPELLS = {}

--[[
How We Got the Data

Last Validated
	2026-12-18, wago.tools, TBC Anniversary 2.5.6.71321

Notes
	- Spell IDs that feature code needs by name rather than from a list: the sample spells the options panels use for their preview messages.
	- THANK_YOU_MACRO_ICONS are the icons a Thank You Button macro can wear (Options/Options-Thank-You-Button.lua): bold, distinct item art nobody keeps on a bar, so a Thank You macro stands out. Each is a texture file ID present under the same ID on Classic Era, TBC Anniversary and WoW Forever. The client gives an icon no name, so the Icon dropdown shows each one as its picture alone, in this order. The second field is the button that starts on it, so buttons 2 through 5 each start on their own icon.
	- RETURN_BUFF_SPELLS are the everyday buffs each class can cast back with Drive-By Buffs (Features/Buff-Back.lua), beside that class's Good News buffs. One row is one buff: its rank IDs, lowest learn level first, named after the first. The macro casts by name, and on clients with ranks picks the rank the last buffer's level can take (ns.GetBuffBackRank). Only IDs this client's SpellName holds are listed, and a class with none has no entry.
	- After the IDs come Good to Go's Buff Duty marks, read in Features/Buff-Back.lua: covers marks a party-wide version (Gift of the Wild), never offered on its own, that counts as wearing the buff whose first ID it names; situational starts a buff unticked under Buffs to Offer (Thorns, Water Walking); manaOnly skips the classes with no mana (Arcane Intellect, Blessing of Wisdom, Divine Spirit), and noCasters skips the casters, who get nothing from melee attack power (Blessing of Might), both class lists in Data/Data.lua; exclusive names a family of which you keep only one of your own on a player (a Paladin's blessings, their Greater versions with them).
	- CURE_SPELLS is empty here: Dispels & Cures matches cure casts only on WoW Forever (ns.DISPELS_FROM_CASTS in Features/Core.lua).
	- On this client 132 is named Detect Invisibility. Earth Shield's 379, also on the shaman skill line, is the heal it triggers, never cast, so it is left out.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/ManifestInterfaceData?build=2.5.6.71321
	https://wago.tools/db2/SpellName?build=2.5.6.71321
	https://wago.tools/db2/Spell?build=2.5.6.71321
	https://wago.tools/db2/SpellLevels?build=2.5.6.71321
	https://wago.tools/db2/SkillLineAbility?build=2.5.6.71321
	https://wago.tools/db2/SkillLine?build=2.5.6.71321
	https://wago.tools/db2/SpellCastingRequirements?build=2.5.6.71321
	https://wago.tools/db2/SpellEquippedItems?build=2.5.6.71321

QuestieDB
	None.
]]
