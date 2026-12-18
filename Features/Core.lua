local ADDON_NAME, ns = ...
local L = ns.L

--------------------------------------------------------------------------------
-- Version
--------------------------------------------------------------------------------

local function GetVersion()
	local version = C_AddOns.GetAddOnMetadata(ADDON_NAME, "Version")
	if not version or version:find("@") then
		return "Dev"
	end
	return version
end

ns.Version = GetVersion()

--------------------------------------------------------------------------------
-- Saved Variables
--------------------------------------------------------------------------------

--[[
    A profile switch / copy / reset swaps every user setting at once, so bring
    the Thank You macros in line with the incoming profile and refresh any open
    options panels off the new values. Settings read live from the database update
    themselves; anything applied imperatively, like a macro on the bars, has to
    be re-applied here.
]]
function ns:ApplyProfile()
	if ns.ReconcileMacros then
		ns.ReconcileMacros()
	end
	if ns.ApplyMinimapButton then
		ns:ApplyMinimapButton()
	end
	if ns.ApplyReturnFavorProfile then
		ns.ApplyReturnFavorProfile()
	end
	ns.RefreshSettings()
end

--[[
    Characters from another game version, dropped without a word. AceDB keys
    a character "Name - Realm" on realm clients and "First Last" on the
    realm-free ones (WoW Forever), so a saved key shaped the other way from
    the one being played came from a copied WTF folder: its char section,
    its profile choice and, unless someone still uses it, its own profile go.
]]
local REALM_KEY_SEPARATOR = " - "

---@param characterKey any
---@param realmClient boolean
---@return boolean
local function IsOtherClientKey(characterKey, realmClient)
	if type(characterKey) ~= "string" then
		return true
	end
	return (characterKey:find(REALM_KEY_SEPARATOR, 1, true) ~= nil) ~= realmClient
end

---@param sv table # the saved table, or one of its namespaces
---@param realmClient boolean
---@param profilesInUse table<string, boolean>
---@return nil
local function PruneSavedTable(sv, realmClient, profilesInUse)
	local pruned = {}
	for _, section in ipairs({ "char", "profileKeys" }) do
		local characters = sv[section]
		if type(characters) == "table" then
			for characterKey in pairs(characters) do
				if IsOtherClientKey(characterKey, realmClient) then
					characters[characterKey] = nil
					pruned[characterKey] = true
				end
			end
		end
	end
	if type(sv.profiles) == "table" then
		for characterKey in pairs(pruned) do
			if not profilesInUse[characterKey] then
				sv.profiles[characterKey] = nil
			end
		end
	end
end

---@return nil
local function PruneOtherClientCharacters()
	local currentKey = ns.db.keys and ns.db.keys.char
	local sv = ns.db.sv
	if type(currentKey) ~= "string" or type(sv) ~= "table" then
		return
	end
	local realmClient = currentKey:find(REALM_KEY_SEPARATOR, 1, true) ~= nil
	local profilesInUse = { [ns.db.keys.profile or ""] = true }
	for characterKey, profileName in pairs(sv.profileKeys or {}) do
		if not IsOtherClientKey(characterKey, realmClient) then
			profilesInUse[profileName] = true
		end
	end
	PruneSavedTable(sv, realmClient, profilesInUse)
	for _, namespace in pairs(sv.namespaces or {}) do
		if type(namespace) == "table" then
			PruneSavedTable(namespace, realmClient, profilesInUse)
		end
	end
end

--[[
    MIGRATION (remove after 2027-02-11): before Send Messages In, the thank-you
    whisper always went out in the client's language. A profile that had
    whispers switched on keeps on whispering in that language: it gets the
    client's locale as its message language and, where it still used the
    default text, that language's default. Read from the raw saved table before
    AceDB fills in defaults, since a value left at its old default is simply
    absent there. Runs once per account, stamped so a player who later picks
    English is never switched back.
]]
local function MigrateMessageLanguage()
	local sv = TFTBDB
	if type(sv) ~= "table" or sv.messageLanguageMigrated then
		return
	end
	local locale = GetLocale()
	if locale == ns.Data.DEFAULT_MESSAGE_LANGUAGE or not ns.GetMessageLanguageInfo(locale) then
		return
	end
	for _, profile in pairs(type(sv.profiles) == "table" and sv.profiles or {}) do
		local strangers = type(profile) == "table" and profile.strangers
		if type(strangers) == "table" and strangers.whisperEnabled == true and profile.messageLanguage == nil then
			profile.messageLanguage = locale
			if strangers.whisperMessage == nil then
				strangers.whisperMessage = ns.GetDefaultThanksWhisper(locale)
			end
		end
	end
end

local function InitializeDatabase()
	MigrateMessageLanguage()
	ns.db = LibStub("AceDB-3.0"):New("TFTBDB", ns.DATABASE_DEFAULTS, true)
	PruneOtherClientCharacters()
	-- MIGRATION (remove after 2027-02-11): stamps the account so MigrateMessageLanguage runs once, fresh installs included.
	ns.db.sv.messageLanguageMigrated = true
	--[[
	    MIGRATION (remove after 2027-02-03): the timers moved from a seconds-only
	    list to one standard list of times. A saved timer that isn't on its new
	    list moves up to the next step, so what is stored matches what the
	    dropdowns show. A value left at its default isn't saved, so it simply
	    takes the new default.
	]]
	local timers = {
		{ "strangers", "praiseCooldown", ns.Data.PRAISE_COOLDOWN_CHOICES },
		{ "strangers", "cooldown", ns.Data.SOURCE_COOLDOWN_CHOICES },
		{ "strangers", "minBuffDuration", ns.Data.MIN_DURATION_CHOICES },
		{ "strangers", "praiseDelay", ns.Data.PRAISE_DELAY_CHOICES },
		{ "wave", "cooldown", ns.Data.WAVE_COOLDOWN_CHOICES },
	}
	for _, profile in pairs(ns.db.profiles) do
		for _, timer in ipairs(timers) do
			local section = type(profile) == "table" and profile[timer[1]]
			local value = type(section) == "table" and section[timer[2]]
			if type(value) == "number" then
				section[timer[2]] = ns.NextStepUp(timer[3], value)
			end
		end
	end
	-- Saved every login so the Ignored Buffs tree can color any character by class.
	local _, classToken = UnitClass("player")
	ns.db.char.classToken = classToken or false
	for _, msg in ipairs({ "OnProfileChanged", "OnProfileReset", "OnProfileCopied" }) do
		ns.db.RegisterCallback(ns, msg, "ApplyProfile")
	end
end

--------------------------------------------------------------------------------
-- Event Dispatch
--------------------------------------------------------------------------------

--[[
    Dispels & Cures: Classic Era and TBC Anniversary read who cleared a debuff
    off you from the combat log. WoW Forever has no combat log for add-ons, so
    it matches a nearby player's cure cast to a debuff dropping off you, out of
    combat only (Features/Dispels-Cures.lua). Every other flavor goes without.
]]
ns.DISPELS_FROM_COMBAT_LOG = ns.FLAVOR == "Vanilla" or ns.FLAVOR == "TBC"
ns.DISPELS_FROM_CASTS = ns.FLAVOR == "Camelot"
ns.DISPELS_AVAILABLE = ns.DISPELS_FROM_COMBAT_LOG or ns.DISPELS_FROM_CASTS

--[[
    The complete list of events the add-on uses. Core owns it, the dispatcher
    registers the frame from it, and Diagnostics reads it -- so the registered
    set, the tap the event log relies on, and the event-registration probe can
    never drift from one another. To use a new event, add it here and attach its
    handler with ns.SetEventHandler; never register a frame anywhere else.
]]
ns.EVENT_NAMES = {
	"PLAYER_LOGIN",
	"PLAYER_ENTERING_WORLD",
	"LOADING_SCREEN_DISABLED",
	-- Wave to Friends: mousing over a character.
	"UPDATE_MOUSEOVER_UNIT",
	--[[
	    Combat ending: Buff Back's macro edit held back by combat goes through,
	    Give Thanks sends the praise it held back (Praise, and on WoW Forever
	    and Retail the buffs Buff-Tracking couldn't read), and the Return the
	    Favor window redraws. One handler, below.
	]]
	"PLAYER_REGEN_ENABLED",
	--[[
	    Your target changing, or a buff landing on or leaving them: Return
	    Buff's macro and the Return the Favor window follow your target. One
	    handler each, below.
	]]
	"PLAYER_TARGET_CHANGED",
	"UNIT_AURA",
}

--[[
    Add-ons can't register the combat log on WoW Forever or Retail:
    COMBAT_LOG_EVENT_UNFILTERED there raises ADDON_ACTION_FORBIDDEN, which
    pcall can't catch, so both read buffs on you from UNIT_AURA instead.

    Good News, which both leave out, needs your own casts and your pet's:
    SENT names who you cast at and SUCCEEDED confirms the cast went off.
    SUCCEEDED is heard on every flavor: Return the Favor marks a buff given
    when your cast from its window goes off.
]]
local AURAS_ON_YOU = ns.FLAVOR == "Camelot" or ns.FLAVOR == "Mainline"
if not AURAS_ON_YOU then
	table.insert(ns.EVENT_NAMES, "COMBAT_LOG_EVENT_UNFILTERED")
	table.insert(ns.EVENT_NAMES, "UNIT_SPELLCAST_SENT")
end
table.insert(ns.EVENT_NAMES, "UNIT_SPELLCAST_SUCCEEDED")

--[[
    Unit events the add-on only ever needs for these units register with
    RegisterUnitEvent, so the client never wakes the dispatcher for every
    nameplate and raid member. Every other event registers unfiltered.
    UNIT_AURA is your target's on every flavor, and yours too on WoW Forever
    and Retail.
]]
ns.EVENT_UNITS = {
	UNIT_AURA = AURAS_ON_YOU and { "player", "target" } or { "target" },
	UNIT_SPELLCAST_SENT = { "player", "pet" },
	UNIT_SPELLCAST_SUCCEEDED = { "player", "pet" },
}

--[[
    Dispels & Cures on WoW Forever, which has no Good News: a nearby player's
    cure cast, matched to a debuff dropping off you. Their casts reach add-ons
    only through whatever unit token shows them (target, mouseover, a
    nameplate), so this one registers for every unit.
]]
if ns.DISPELS_FROM_CASTS then
	ns.EVENT_UNITS.UNIT_SPELLCAST_SUCCEEDED = nil
end

--[[
    Every event routes through this one dispatcher, which is what lets the
    diagnostics event log capture everything from a single tap. Attaching the same
    event twice replaces the earlier handler -- one owner per event.
]]
local eventFrame = CreateFrame("Frame")
local eventHandlers = {}

function ns.SetEventHandler(event, handler)
	eventHandlers[event] = handler
end

eventFrame:SetScript("OnEvent", function(_, event, ...)
	if ns.diagnostics and ns.diagnostics.logging then
		ns:LogEvent(event, ...)
	end
	local handler = eventHandlers[event]
	if handler then
		handler(...)
	end
end)

for _, event in ipairs(ns.EVENT_NAMES) do
	local units = ns.EVENT_UNITS[event]
	if units then
		eventFrame:RegisterUnitEvent(event, unpack(units))
	else
		eventFrame:RegisterEvent(event)
	end
end

--------------------------------------------------------------------------------
-- Lifecycle
--------------------------------------------------------------------------------

--[[
    The login sequence owns ordering: the saved variables must exist before any
    feature reads them or any panel registers (the Profiles panel binds to ns.db).
    Feature logic lives in the feature modules; Core only calls their setup hooks
    in the right order.
]]
local function OnPlayerLogin()
	InitializeDatabase()

	if ns.RegisterOptionsPanels then
		ns.RegisterOptionsPanels()
	end

	if ns.RegisterMinimapButton then
		ns:RegisterMinimapButton()
	end

	if ns.SetupBuffTracking then
		ns.SetupBuffTracking()
	end

	if ns.SetupGoodNews then
		ns.SetupGoodNews()
	end

	if ns.CreateAutoMacro then
		ns:CreateAutoMacro()
	end
end

-- Once per session: PLAYER_ENTERING_WORLD refires on every loading screen.
local welcomeMessageShown = false

function ns.PrintWelcome()
	if not ns.db.profile.showWelcome or welcomeMessageShown then
		return
	end
	ns:PrintMessage(L["CHAT_LOADED"]:format(ns.Version))
	welcomeMessageShown = true
end

local function OnPlayerEnteringWorld()
	if ns.db then
		ns.PrintWelcome()
	end
end

-- Every feature that waits out combat, in one handler: an event has one owner.
local function OnPlayerRegenEnabled()
	if ns.OnBuffBackCombatEnd then
		ns.OnBuffBackCombatEnd()
	end
	if ns.OnBuffTrackingCombatEnd then
		ns.OnBuffTrackingCombatEnd()
	end
	if ns.FlushCombatThanks then
		ns.FlushCombatThanks()
	end
	if ns.OnReturnFavorCombatEnd then
		ns.OnReturnFavorCombatEnd()
	end
end

-- Your target changing, or their buffs: Return Buff's macro and the Return the Favor window catch up.
local function OnTargetChanged()
	if ns.OnBuffBackTargetChanged then
		ns.OnBuffBackTargetChanged()
	end
	if ns.db and ns.RequestReturnFavorRefresh then
		ns.RequestReturnFavorRefresh()
	end
end

-- Your target's buffs go to OnTargetChanged; yours, on WoW Forever and Retail, to Buff-Tracking.
local function OnUnitAura(unit, updateInfo)
	if not ns.IsPlain(unit) then
		return
	end
	if unit == "target" then
		OnTargetChanged()
	elseif unit == "player" and ns.OnPlayerAura then
		ns.OnPlayerAura(unit, updateInfo)
	end
end

--[[
    A cast going off, in one handler: Good News' whisper, Dispels & Cures'
    cure on WoW Forever, and Return the Favor's buff marked given. Each
    checks whose cast it was.
]]
local function OnUnitSpellcastSucceeded(unit, castGUID, spellID)
	if ns.OnGoodNewsCastSucceeded then
		ns.OnGoodNewsCastSucceeded(unit, castGUID, spellID)
	end
	if ns.OnCureCastSucceeded then
		ns.OnCureCastSucceeded(unit, castGUID, spellID)
	end
	if ns.OnReturnFavorCastSucceeded then
		ns.OnReturnFavorCastSucceeded(unit, spellID)
	end
end

ns.SetEventHandler("PLAYER_LOGIN", OnPlayerLogin)
ns.SetEventHandler("PLAYER_ENTERING_WORLD", OnPlayerEnteringWorld)
ns.SetEventHandler("PLAYER_REGEN_ENABLED", OnPlayerRegenEnabled)
ns.SetEventHandler("PLAYER_TARGET_CHANGED", OnTargetChanged)
ns.SetEventHandler("UNIT_AURA", OnUnitAura)
ns.SetEventHandler("UNIT_SPELLCAST_SUCCEEDED", OnUnitSpellcastSucceeded)
