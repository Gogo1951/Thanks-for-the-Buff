local ADDON_NAME, ns = ...
ns.L = LibStub("AceLocale-3.0"):GetLocale(ADDON_NAME)
ns.Data = {}

local Data = ns.Data

-- The SavedVariables global the TOC declares; Diagnostics dumps it by this name.
ns.SAVED_VARIABLES_NAME = "TFTBDB"

--------------------------------------------------------------------------------
-- Colors (UI Palette)
--------------------------------------------------------------------------------

--[[
    Raw hex palette only. The derived COLORS table (with the |cff escape prefix)
    and the ns.GetColor accessor live in Features/Utilities.lua, because data
    files hold no logic.
]]
ns.PALETTE = {
	TITLE = "FFD100", -- Gold: Titles, Headers, Section Names, Field Titles
	INFO = "00BBFF", -- Blue: Interactions, Toggles, Links, Keybinds, Slash Commands
	BODY = "FFFFFF", -- White: Descriptions, Options Body Text
	HELP = "CCCCCC", -- Silver: Pro Tips, Helper Text
	TEXT = "FFFFFF", -- White: Messages, Values, Spell Names
	ON = "33CC33", -- Green: On
	OFF = "CC3333", -- Red: Off (menus show Off in MUTED, never red)
	SEPARATOR = "AAAAAA", -- Gray: Separators, Dividers
	MUTED = "808080", -- Dark Gray: Meta-data, Version Numbers
	VALUE = "FFFF99", -- Light Yellow: What a Setting Is Set To, in a Menu
}

--[[
    The client's own spell-link blue, verbatim. Not a palette role, so it is kept
    separate; the exact literal is preserved because ns.GetSpellLink hands it to
    SendChatMessage's hyperlink validator.
]]
ns.SPELL_LINK_COLOR = "71d5ff"

--------------------------------------------------------------------------------
-- Class Colors
--------------------------------------------------------------------------------

--[[
    Every class through Retail, so the table is the same on every flavor: a
    client without Death Knights, Monks or Evokers simply never looks those
    keys up.
]]
Data.CLASS_COLORS = {
	DEATHKNIGHT = "C41E3A",
	DEMONHUNTER = "A330C9",
	DRUID = "FF7C0A",
	EVOKER = "33937F",
	HUNTER = "AAD372",
	MAGE = "3FC7EB",
	MONK = "00FF98",
	PALADIN = "F48CBA",
	PRIEST = "FFFFFF",
	ROGUE = "FFF468",
	SHAMAN = "0070DD",
	WARLOCK = "8788EE",
	WARRIOR = "C69B6D",
}

--------------------------------------------------------------------------------
-- Example Lines
--------------------------------------------------------------------------------

-- The house roster the Example lines name, keyed by class token.
ns.SAMPLE_NAMES = {
	HUNTER = "Spek",
	PRIEST = "Katz",
	ROGUE = "Fathom",
	DRUID = "Aero",
	WARRIOR = "Prima",
	WARLOCK = "Rodlock",
	PALADIN = "Aiek",
	MAGE = "Portalrico",
	SHAMAN = "Xoya",
}

--------------------------------------------------------------------------------
-- Options Registry
--------------------------------------------------------------------------------

-- Keys match each panel's file suffix.
ns.OPTIONS_REGISTRY = {
	General = ADDON_NAME .. "_General",
	GiveThanks = ADDON_NAME .. "_GiveThanks",
	EmotesList = ADDON_NAME .. "_EmotesList",
	IgnoredBuffs = ADDON_NAME .. "_IgnoredBuffs",
	ReturnBuff = ADDON_NAME .. "_ReturnBuff",
	GoodNews = ADDON_NAME .. "_GoodNews",
	GoodNewsAbilities = ADDON_NAME .. "_GoodNewsAbilities",
	ThankYouButton = ADDON_NAME .. "_ThankYouButton",
	WaveToFriends = ADDON_NAME .. "_WaveToFriends",
	Profiles = ADDON_NAME .. "_Profiles",
	FeedbackSupport = ADDON_NAME .. "_FeedbackSupport",
	Diagnostics = ADDON_NAME .. "_Diagnostics",
}

--------------------------------------------------------------------------------
-- Options Layout
--------------------------------------------------------------------------------

-- The grid itself (row, label, control, tree widths) is Options-Kit's, published as ns.OPTIONS_*.

-- The Ignored Buffs rows' promote column, sized to hold "All Characters" without truncating.
ns.OPTIONS_PROMOTE_WIDTH = 0.9

--[[
    The Ignored Buffs panel names one scope per list. Every scope but one is an
    AceDB char key ("Name - Realm", or "First Last" on WoW Forever, never
    localized), so the account-wide list
    needs a key no character can collide with -- hence the asterisks, which no
    character or realm name can contain.
]]
ns.LIST_SCOPE_GLOBAL = "**global**"

--------------------------------------------------------------------------------
-- Constants
--------------------------------------------------------------------------------

Data.SAFETY_PAUSE = 3

--[[
    SendChatMessage rejects a longer body outright, and the ceiling is bytes: a
    non-Latin locale spends 2-3 of them per character.
]]
ns.CHAT_MESSAGE_MAX_LENGTH = 255

--[[
    How Good News confirms a cast of yours went where you aimed it, one per
    row of Data/<Flavor>/Good-News-Abilities-<Flavor>.lua:

    - AURA: a buff; the whisper can say how long it lasts, read off the player
      you cast it on.
    - CAST: a one-shot with no buff to time (Rebirth, Lay on Hands).
    - RESURRECT: a cast that can fail (Jumper Cables). The whisper waits for the
      combat log to report the revive, so WoW Forever, whose combat log add-ons
      can't read, lists no such row.
]]
Data.GOOD_NEWS_DETECT = { AURA = "AURA", CAST = "CAST", RESURRECT = "RESURRECT" }

--[[
    Who Good News whispers: ALWAYS, anyone you cast a tracked ability on, or
    GROUP, only your party or raid. Doubles as the dropdown's display order.
]]
Data.GOOD_NEWS_SCOPES = { "ALWAYS", "GROUP" }
--[[
    The Thank You buttons. One row each: the settings key it stores under, the
    macro it offers to create, and the slash command that macro runs.

    Everything else about a button -- its options section, its macro, its command
    -- is generated from this list, so the count is a property of the data.
    Button 1 keeps its "- Thank" macro name and its on-by-default settings; 2
    through 5 start switched off. Every name leads with a dash, so the whole
    family sorts together at the top of the macro list.
]]
Data.THANK_YOU_BUTTONS = {
	--[[
	    singleEmote: the button fires ONE chosen emote, picked from a dropdown,
	    instead of a random one from a checklist. It changes the stored shape too --
	    `emote` (a single token) rather than `emotes` (a set) -- which is what the
	    options panel and RunThankYou branch on. A button without it performs a
	    random emote from its checklist.
	]]
	{ profileKey = "slash", macroName = "- Thank", command = "/thankyou" },
	{ profileKey = "slash2", macroName = "- TFTB 2", command = "/thankyou2", singleEmote = true },
	{ profileKey = "slash3", macroName = "- TFTB 3", command = "/thankyou3", singleEmote = true },
	{ profileKey = "slash4", macroName = "- TFTB 4", command = "/thankyou4", singleEmote = true },
	{ profileKey = "slash5", macroName = "- TFTB 5", command = "/thankyou5", singleEmote = true },
}

--[[
    The Drive-By Buffs macro: account-wide, like the Thank You macros, so it
    never takes one of a character's own slots; each character rewrites it with
    its own buff and target as it logs in. It wears the icon of the buff it would
    cast, or the Thank You macro's ribbon (Data.THANK_YOU_DEFAULT_ICON) when
    the game has none for it. The name is 16 characters, the most the game takes.
]]
Data.BUFF_BACK_MACRO = "- Drive-By Buffs"

--[[
    The macro casts a rank the player who buffed you can take: a rank lands
    only on a player no more than RETURN_BUFF_RANK_GAP levels below the level
    it's learned at (Wrath and earlier).
]]
Data.RETURN_BUFF_RANK_GAP = 10

--[[
    The Drive-By Buffs window (Features/Return-Favor.lua): how long a
    stranger stays listed after their last buff, in seconds, the choices
    Good to Go's Buff Duty offers; at most RETURN_FAVOR_MAX of them at once,
    the one who buffed you longest ago making room; and its icons' size, the
    maintainer's 20 (Style Guide → WINDOWS).
]]
Data.RETURN_FAVOR_SECONDS_CHOICES = { 20, 40, 60 }
Data.RETURN_FAVOR_MAX = 5
Data.RETURN_FAVOR_ICON_SIZE = 20

--[[
    Which buffs suit whom, as Good to Go's Buff Duty judges it. A row of
    ns.RETURN_BUFF_SPELLS marked noCasters (Blessing of Might) skips the
    classes below that get nothing from melee attack power; one marked
    manaOnly (Arcane Intellect, Wisdom, Divine Spirit) skips the classes with
    no mana. A row marked situational starts unticked under Buffs to Offer,
    and a row with covers is a party-wide version (Gift of the Wild): never
    offered itself, it counts as already having the buff it covers. Rows
    sharing an exclusive family (a Paladin's blessings) count as had while
    the player wears another of YOURS from it, Greater versions included:
    you can keep only one on them, as Good to Go's Buff Duty knows.
]]
Data.CASTER_CLASSES = {
	MAGE = true,
	PRIEST = true,
	WARLOCK = true,
}
Data.NO_MANA_CLASSES = {
	DEATHKNIGHT = true,
	ROGUE = true,
	WARRIOR = true,
}

--[[
    The Thank You macros' own icon, a texture file ID (inv_misc_ribbon_01): the
    Icon dropdown's Default. ns.THANK_YOU_MACRO_ICONS holds the rest.
]]
Data.THANK_YOU_DEFAULT_ICON = 134411

--[[
    Every timer in the add-on offers a slice of one standard list of times:
    Off, 1, 2, 3, 5, 10, 15, 30 Seconds, 1, 2, 5, 10, 15, 30 Minutes, 1 Hour.
    Each list is in seconds and doubles as its dropdown's display order. The
    labels come from ns.FormatDuration, in Seconds, Minutes and Hours, so 60
    reads "1 Minute". A stored value that isn't on its list moves up to the next
    step (ns.NextStepUp), so no timer gets shorter.
]]

--[[
    Thanks Cooldown: the gap between any two thanks, whoever buffed you. 0 is
    Off. It runs to 5 Minutes so the old list's 89 and 144 seconds move up, not
    down.
]]
Data.PRAISE_COOLDOWN_CHOICES = { 0, 1, 2, 3, 5, 10, 15, 30, 60, 120, 300 }

--[[
    Same-Player Cooldown's Once per Session: each player is thanked once
    until the next /reload or login. Give Thanks uses 0 for Off, so it can't
    borrow Wave's 0.
]]
Data.ONCE_PER_SESSION = -1

-- Same-Player Cooldown: the gap between two thanks to the same player. 0 is Off; Once per Session is last.
Data.SOURCE_COOLDOWN_CHOICES = { 0, 1, 2, 3, 5, 10, 15, 30, 60, 120, 300, 600, 900, 1800, 3600, Data.ONCE_PER_SESSION }

-- Minimum Buff Duration: a buff shorter than this is not reacted to. 0 is Off.
Data.MIN_DURATION_CHOICES = { 0, 5, 10, 15, 30, 60, 120, 300 }

-- Thanks Delay lengths. Its switch is the Off; the menu lists Off last (Features/Minimap-Menu.lua).
Data.PRAISE_DELAY_CHOICES = { 1, 2, 3, 5 }

--[[
    Wave to Friends' per-player cooldown. Waves are social, not reactive, so
    its slice starts at 1 Minute. The trailing 0 is Once per Session: greet each
    player once until the next /reload or login.
]]
Data.WAVE_COOLDOWN_CHOICES = { 60, 120, 300, 600, 900, 1800, 3600, 0 }

-- The emote a new Custom List name starts on: the first of these this client has, else None.
Data.WAVE_CUSTOM_DEFAULT_EMOTES = { "SHOO", "WAVE" }

--[[
    {rt1} Star, {rt2} Circle, {rt3} Diamond, {rt4} Triangle,
    {rt5} Moon, {rt6} Square, {rt7} Cross, {rt8} Skull
]]
ns.TARGET_MARKER = "{rt1}" -- Star

ns.LINKS = {
	CURSEFORGE = "https://www.curseforge.com/wow/addons/thanks-for-the-buff-revisited",
	GITHUB = "https://github.com/Gogo1951/Thanks-for-the-Buff",
	DISCORD = "https://discord.gg/eh8hKq992Q",
	WAGO = "https://addons.wago.io/addons/thanks-for-the-buff",
}

-- Good to Go, the add-on several former TFTB features moved to.
ns.GOOD_TO_GO_LINKS = {
	CURSEFORGE = "https://www.curseforge.com/wow/addons/good-to-go",
	WAGO = "https://addons.wago.io/addons/good-to-go",
}

--------------------------------------------------------------------------------
-- Emotes
--------------------------------------------------------------------------------

--[[
    The emote groups, in the order every emote checklist lists them (Emotes
    List and Wave to Friends' tabs). Each
    flavor's Data/<Flavor>/Emote-Groups-<Flavor>.lua sorts its tokens into them.
]]
Data.EMOTE_GROUPS = { "Text", "Gesture", "Voice", "Pose" }

--[[
    The curated praise emotes: the ones Give Thanks starts with checked, and
    the whole list Thank You Button 1 offers. Only tokens: the client performs
    each emote and writes its line in the player's own language, so TFTB never
    carries a copy of that text.
]]
Data.EMOTES = {
	{ token = "CHEER" },
	{ token = "DRINK" },
	{ token = "FLEX" },
	{ token = "GRIN" },
	{ token = "HIGHFIVE" },
	{ token = "PRAISE" },
	{ token = "SALUTE" },
	{ token = "SMILE" },
	{ token = "THANK" },
	{ token = "WHOA" },
	{ token = "WINK" },
	-- Token is NOD: /yes is one of its command aliases, and no client has a YES token.
	{ token = "NOD" },
}
