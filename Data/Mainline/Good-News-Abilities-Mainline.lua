local _, ns = ...
local Data = ns.Data

local AURA, CAST = Data.GOOD_NEWS_DETECT.AURA, Data.GOOD_NEWS_DETECT.CAST

-- { class, detect, labelItem, noDuration, triggers = { { spell, aura, item } } }, -- Name
ns.GOOD_NEWS_ABILITIES = {
	-- Death Knight --------------------------------------------------------------
	{
		class = "DEATHKNIGHT",
		detect = CAST,
		triggers = {
			{ spell = 61999 },
		},
	}, -- Raise Ally
	-- Druid ---------------------------------------------------------------------
	{
		class = "DRUID",
		detect = AURA,
		triggers = {
			{ spell = 29166 },
		},
	}, -- Innervate
	{
		class = "DRUID",
		detect = CAST,
		triggers = {
			{ spell = 20484 },
		},
	}, -- Rebirth
	{
		class = "DRUID",
		detect = AURA,
		triggers = {
			{ spell = 102342 },
		},
	}, -- Ironbark
	-- Evoker --------------------------------------------------------------------
	{
		class = "EVOKER",
		detect = AURA,
		triggers = {
			{ spell = 360827 },
		},
	}, -- Blistering Scales
	{
		class = "EVOKER",
		detect = AURA,
		triggers = {
			{ spell = 409311 },
		},
	}, -- Prescience
	{
		class = "EVOKER",
		detect = AURA,
		triggers = {
			{ spell = 369459 },
		},
	}, -- Source of Magic
	{
		class = "EVOKER",
		detect = AURA,
		triggers = {
			{ spell = 357170 },
		},
	}, -- Time Dilation
	-- Hunter --------------------------------------------------------------------
	{
		class = "HUNTER",
		detect = AURA,
		triggers = {
			{ spell = 53271 },
		},
	}, -- Master's Call
	{
		class = "HUNTER",
		detect = AURA,
		noDuration = true,
		triggers = {
			{ spell = 34477, aura = 35079 },
		},
	}, -- Misdirection
	{
		class = "HUNTER",
		detect = AURA,
		triggers = {
			{ spell = 53480 },
		},
	}, -- Roar of Sacrifice
	-- Monk ----------------------------------------------------------------------
	{
		class = "MONK",
		detect = AURA,
		triggers = {
			{ spell = 116849 },
		},
	}, -- Life Cocoon
	{
		class = "MONK",
		detect = AURA,
		triggers = {
			{ spell = 116841 },
		},
	}, -- Tiger's Lust
	-- Paladin -------------------------------------------------------------------
	{
		class = "PALADIN",
		detect = AURA,
		triggers = {
			{ spell = 53563 },
		},
	}, -- Beacon of Light
	{
		class = "PALADIN",
		detect = AURA,
		triggers = {
			{ spell = 156910 },
		},
	}, -- Beacon of Faith
	{
		class = "PALADIN",
		detect = AURA,
		triggers = {
			{ spell = 1044 },
		},
	}, -- Blessing of Freedom
	{
		class = "PALADIN",
		detect = AURA,
		triggers = {
			{ spell = 1022 },
		},
	}, -- Blessing of Protection
	{
		class = "PALADIN",
		detect = AURA,
		triggers = {
			{ spell = 6940 },
		},
	}, -- Blessing of Sacrifice
	{
		class = "PALADIN",
		detect = AURA,
		triggers = {
			{ spell = 204018 },
		},
	}, -- Blessing of Spellwarding
	{
		class = "PALADIN",
		detect = CAST,
		triggers = {
			{ spell = 391054 },
		},
	}, -- Intercession
	{
		class = "PALADIN",
		detect = CAST,
		triggers = {
			{ spell = 633 },
		},
	}, -- Lay on Hands
	-- Priest --------------------------------------------------------------------
	{
		class = "PRIEST",
		detect = AURA,
		triggers = {
			{ spell = 47788 },
		},
	}, -- Guardian Spirit
	{
		class = "PRIEST",
		detect = CAST,
		triggers = {
			{ spell = 73325 },
		},
	}, -- Leap of Faith
	{
		class = "PRIEST",
		detect = AURA,
		triggers = {
			{ spell = 33206 },
		},
	}, -- Pain Suppression
	{
		class = "PRIEST",
		detect = AURA,
		triggers = {
			{ spell = 10060 },
		},
	}, -- Power Infusion
	-- Rogue ---------------------------------------------------------------------
	{
		class = "ROGUE",
		detect = AURA,
		noDuration = true,
		triggers = {
			{ spell = 57934 },
		},
	}, -- Tricks of the Trade
	-- Shaman --------------------------------------------------------------------
	{
		class = "SHAMAN",
		detect = AURA,
		triggers = {
			{ spell = 2825 },
		},
	}, -- Bloodlust
	{
		class = "SHAMAN",
		detect = AURA,
		triggers = {
			{ spell = 32182 },
		},
	}, -- Heroism
	{
		class = "SHAMAN",
		detect = AURA,
		triggers = {
			{ spell = 546 },
		},
	}, -- Water Walking
	-- Warlock -------------------------------------------------------------------
	{
		class = "WARLOCK",
		detect = AURA,
		triggers = {
			{ spell = 5697 },
		},
	}, -- Unending Breath
	-- Warrior -------------------------------------------------------------------
	{
		class = "WARRIOR",
		detect = AURA,
		noDuration = true,
		triggers = {
			{ spell = 3411 },
		},
	}, -- Intervene
	-- Items ---------------------------------------------------------------------
	{
		detect = AURA,
		triggers = {
			{ spell = 35476, item = 29529 },
		},
	}, -- Drums of Battle
	{
		detect = AURA,
		triggers = {
			{ spell = 35478, item = 29531 },
		},
	}, -- Drums of Restoration
	{
		detect = AURA,
		triggers = {
			{ spell = 35477, item = 29530 },
		},
	}, -- Drums of Speed
	{
		detect = AURA,
		triggers = {
			{ spell = 35475, item = 29528 },
		},
	}, -- Drums of War
	-- Warlock -------------------------------------------------------------------
	{
		class = "WARLOCK",
		detect = AURA,
		triggers = {
			{ spell = 20707 },
		},
	}, -- Soulstone
	-- Items ---------------------------------------------------------------------
	{
		detect = AURA,
		labelItem = 1181,
		triggers = {
			{ spell = 8112, item = 1181 },
			{ spell = 8113, item = 1712 },
			{ spell = 8114, item = 4424 },
			{ spell = 12177, item = 10306 },
			{ spell = 33080, item = 27501 },
			{ spell = 43197, item = 33460 },
			{ spell = 48103, item = 37097 },
			{ spell = 48104, item = 37098 },
			{ spell = 89342, item = 63307 },
		},
	}, -- Scroll of Versatility
	{
		detect = AURA,
		labelItem = 1180,
		triggers = {
			{ spell = 8099, item = 1180 },
			{ spell = 8100, item = 1711 },
			{ spell = 8101, item = 4422 },
			{ spell = 12178, item = 10307 },
			{ spell = 33081, item = 27502 },
			{ spell = 43198, item = 33461 },
			{ spell = 48101, item = 37093 },
			{ spell = 48102, item = 37094 },
			{ spell = 89345, item = 63306 },
		},
	}, -- Scroll of Stamina
	{
		detect = AURA,
		labelItem = 954,
		triggers = {
			{ spell = 8118, item = 954 },
			{ spell = 8119, item = 2289 },
			{ spell = 8120, item = 4426 },
			{ spell = 12179, item = 10310 },
			{ spell = 33082, item = 27503 },
			{ spell = 43199, item = 33462 },
			{ spell = 58448, item = 43465 },
			{ spell = 58449, item = 43466 },
			{ spell = 89346, item = 63304 },
		},
	}, -- Scroll of Strength
	{
		detect = AURA,
		labelItem = 3013,
		triggers = {
			{ spell = 8091, item = 3013 },
			{ spell = 8094, item = 1478 },
			{ spell = 8095, item = 4421 },
			{ spell = 12175, item = 10305 },
			{ spell = 33079, item = 27500 },
			{ spell = 43196, item = 33459 },
			{ spell = 58452, item = 43467 },
			{ spell = 58453, item = 43468 },
			{ spell = 89344, item = 63308 },
		},
	}, -- Scroll of Protection
	{
		detect = AURA,
		labelItem = 955,
		triggers = {
			{ spell = 8096, item = 955 },
			{ spell = 8097, item = 2290 },
			{ spell = 8098, item = 4419 },
			{ spell = 12176, item = 10308 },
			{ spell = 33078, item = 27499 },
			{ spell = 43195, item = 33458 },
			{ spell = 48099, item = 37091 },
			{ spell = 48100, item = 37092 },
			{ spell = 89347, item = 63305 },
		},
	}, -- Scroll of Intellect
	{
		detect = AURA,
		labelItem = 3012,
		triggers = {
			{ spell = 8115, item = 3012 },
			{ spell = 8116, item = 1477 },
			{ spell = 8117, item = 4425 },
			{ spell = 12174, item = 10309 },
			{ spell = 33077, item = 27498 },
			{ spell = 43194, item = 33457 },
			{ spell = 58450, item = 43463 },
			{ spell = 58451, item = 43464 },
			{ spell = 89343, item = 63303 },
		},
	}, -- Scroll of Agility
	{
		detect = AURA,
		triggers = {
			{ spell = 23060 },
		},
	}, -- Battle Squawk
}

--[[
How We Got the Data

Last Validated
	2026-12-18, wago.tools, Retail 12.1.7.71535

Notes
	- The spells and items you cast on another player that Good News can whisper them about (Features/Good-News.lua). One entry is one checkbox on the Tracked Abilities panel. Hand-picked, not queried: each is a buff, cooldown or rescue cast on one other player, where knowing who gave it is worth a whisper.
	- Retail's TOC leaves Good News out, as WoW Forever's does, so on this client the class AURA rows feed only Drive-By Buffs' list (Features/Buff-Back.lua) and Diagnostics. The rows are kept whole so Good News can load here later without new data.
	- The name after each entry is for people; the panel takes names, icons and tooltips from the game. StyLua spreads long entries over several lines, so find one by the name on its closing brace.
	- class is the class heading on the Tracked Abilities panel. Without one the row sits in the Items list.
	- labelItem is an item whose game name labels a group named after one of its own items (the stat scrolls), so the label is the game's own in every locale.
	- detect is AURA or CAST, from Data.GOOD_NEWS_DETECT in Data/Data.lua. AURA reads the buff's length off the player you cast it on; CAST is a one-shot with nothing to time (Rebirth, Raise Ally, Intercession, Lay on Hands, Leap of Faith). This client's combat log is closed to add-ons, as WoW Forever's is, so no RESURRECT row is listed: the whisper could never release.
	- noDuration marks a buff spent by an event rather than by time, so the whisper leaves out its length: Misdirection and Tricks of the Trade carry it. It matters most on short buffs, which would otherwise slip under the under-a-minute cap and whisper a countdown that means nothing.
	- triggers lists the ranks or variants one checkbox covers: a spell alone, a spell with an aura where the aura's ID differs from the cast's (Misdirection), or an item with the spell it casts, which shows the item's icon and name. UNIT_SPELLCAST_SENT carries the spell ID, so that is what each trigger is matched on.
	- This client has no ranks, so each class row lists one ID its SpellName holds. Every class row is on its class's skill line (SkillLineAbility), a current talent (TraitDefinition) or a pet specialization spell (SpecializationSpells: Master's Call 53271). Soulstone is the warlock's own spell here (20707), cast straight on another player, so it carries no item or labelItem.
	- Tricks of the Trade watches its cast (57934): the 57933 aura older clients put on the ally isn't in this client's SpellName.
	- The stat scrolls run from the first rank to IX, each scroll with the spell it casts. Item 1181 is Scroll of Versatility on this client, so that group reads Scroll of Versatility.
	- Battle Squawk is cast by the Battle Chicken, not by you, so it reaches Good News through your pet's cast events. It carries no item on purpose: item 10725 would label the checkbox as a second Gnomish Battle Chicken.
	- Not tracked: Unholy Frenzy, Fear Ward and the Greater Drums, which this client's SpellName doesn't hold; Vigilance, which it holds but no class talent tree or skill line offers; Goblin Jumper Cables and the Gnomish Army Knife, which need the combat log (RESURRECT); and the bloodlust casts beyond Bloodlust and Heroism (Time Warp, Fury of the Aspects, Primal Rage), left out as on older clients; Beacon of Light's 53652, the heal it passes on, never cast; and Blessing of Sacrifice's 200327, a passive that cuts the damage the paladin takes back, never cast on anyone.
	- Every row starts ticked. A player's own choice is saved in goodNews.watched under each ID the row watches (a trigger's aura when it names one, else its spell), and is never overwritten.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/SpellName?build=12.1.7.71535
	https://wago.tools/db2/Spell?build=12.1.7.71535
	https://wago.tools/db2/SpellMisc?build=12.1.7.71535
	https://wago.tools/db2/SkillLineAbility?build=12.1.7.71535
	https://wago.tools/db2/SkillLine?build=12.1.7.71535
	https://wago.tools/db2/TraitDefinition?build=12.1.7.71535
	https://wago.tools/db2/SpecializationSpells?build=12.1.7.71535
	https://wago.tools/db2/ItemSparse?build=12.1.7.71535

QuestieDB
	None.
]]
