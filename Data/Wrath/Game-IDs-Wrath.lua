local _, ns = ...

-- [constant] = spell id, -- Spell Name
ns.GAME_IDS = {
	SAMPLE_BUFF_SPELL_ID = 1459, -- Arcane Intellect
	SAMPLE_GOOD_NEWS_SPELL_ID = 10060, -- Power Infusion
}

-- { texture file ID, button it starts on }, -- Icon File Name
ns.THANK_YOU_MACRO_ICONS = {}

-- [class token] = { { rank spell ids, lowest first }, -- Spell Name }
ns.RETURN_BUFF_SPELLS = {
	DRUID = {
		{ 1126, 5232, 6756, 5234, 8907, 9884, 9885, 26990 }, -- Mark of the Wild
		{ 21849, 21850, 26991, covers = 1126 }, -- Gift of the Wild
		{ 467, 782, 1075, 8914, 9756, 9910, 26992, situational = true }, -- Thorns
	},
	MAGE = {
		{ 1459, 1460, 1461, 10156, 10157, 27126, manaOnly = true }, -- Arcane Intellect
		{ 23028, 27127, covers = 1459 }, -- Arcane Brilliance
		{ 61316, covers = 1459 }, -- Dalaran Brilliance
	},
	MONK = {
		{ 115921 }, -- Legacy of the Emperor
		{ 116781 }, -- Legacy of the White Tiger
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
		{ 132, situational = true }, -- Detect Lesser Invisibility
		{ 109773 }, -- Dark Intent
	},
}

-- [spell id] = { debuff types it removes }, -- Spell Name
ns.CURE_SPELLS = {}
