local ADDON_NAME, ns = ...
local Data = ns.Data
local L = ns.L
local Kit = ns.MenuKit

--[[
    The mini-map menu, on Menu-Kit v2 (Features/Menu-Kit.lua). One block per
    feature in BLOCKS, in ns.FEATURES order: Give Thanks, Drive-By Buffs (only
    for a character with a buff to cast), Good News (only where it loads, so not
    on WoW Forever) and Wave to Friends, each with its Toggle row and the
    settings players change mid-session, then TFTB Options. The options panel
    stays complete; the menu shows only what this character can use.
]]

Kit.SetText({
	on = L["MENU_ON"],
	off = L["MENU_OFF"],
	toggle = L["MENU_TOGGLE"],
	more = L["MENU_MORE"],
	clicks = {
		RightButton = L["MENU_CLICK_RIGHT"],
	},
})

-- The Ignored Buffs flyout lists this many, then "%d more".
local IGNORED_LIST_MAX = 5

--------------------------------------------------------------------------------
-- Button Clicks
--------------------------------------------------------------------------------

local ReturnFavorRows, ReturnBuffNote

--[[
    Each feature's block: its flyout key and, for Give Thanks alone, the button
    click its Toggle row names, which the button runs too (Style Guide →
    MINIMAP MENU → Button Clicks: one extra click, a Right-Click). Left-Click
    has no job, so it opens and holds the menu.

    Drive-By Buffs has no flyout: its buffs are rows of its own block. Its
    `macro` names the macro its description is formatted with.
]]
local BLOCKS = {
	["strangers.enabled"] = { key = "giveThanks", click = "RightButton", description = "GIVE_THANKS_DESCRIPTION" },
	["buffBack.enabled"] = {
		description = "RETURN_BUFF_MENU_SUMMARY",
		macro = Data.BUFF_BACK_MACRO,
		rows = function()
			return ReturnFavorRows()
		end,
		-- Under Toggle, the way to Good to Go, whose Buff Duty does this and more; gone once Good to Go is running.
		after = function()
			if ns.IsGoodToGoLoaded() then
				return nil
			end
			return {
				{
					kind = "action",
					left = L["GET_GOOD_TO_GO"],
					closes = true,
					onClick = function()
						ns.ShowGoodToGoWindow()
					end,
				},
			}
		end,
	},
	["goodNews.enabled"] = { key = "goodNews", description = "GOOD_NEWS_DESCRIPTION" },
	["wave.enabled"] = { key = "wave", description = "WAVE_DESCRIPTION" },
}

--------------------------------------------------------------------------------
-- Rows
--------------------------------------------------------------------------------

local function Profile()
	return ns.db.profile
end

-- A switch row for one profile setting, its tooltip the option's own caption and description.
local function Switch(settings, field, label, caption, desc, extra)
	local row = {
		kind = "toggle",
		left = label,
		on = settings[field] and true or false,
		tooltip = Kit.OptionTooltip(caption or label, desc),
		onClick = function()
			settings[field] = not settings[field]
		end,
	}
	for key, value in pairs(extra or {}) do
		row[key] = value
	end
	return row
end

-- One choice row per value, the stored one checked.
local function Choices(values, sorting, current, pick)
	local rows = {}
	for _, value in ipairs(sorting) do
		rows[#rows + 1] = {
			kind = "choice",
			left = values[value],
			selected = value == current,
			onClick = function()
				pick(value)
			end,
		}
	end
	return rows
end

--[[
    A timer's choice rows, their values down the right: Once per Session first
    where the list has it, then longest to shortest, then Off on its own at the
    bottom. Data.lua's lists stay in their own order, which the options panel
    and ns.NextStepUp read.
]]
local function TimerChoices(values, choices, current, pick)
	local sorting, off = {}, nil
	for _, value in ipairs(choices) do
		if values[value] == L["MENU_OFF"] then
			off = value
		else
			sorting[#sorting + 1] = value
		end
	end
	local function Length(value)
		return values[value] == L["ONCE_PER_SESSION"] and math.huge or value
	end
	table.sort(sorting, function(a, b)
		return Length(a) > Length(b)
	end)

	local rows = {}
	local function AddRow(value)
		rows[#rows + 1] = {
			kind = "choice",
			right = values[value],
			selected = value == current,
			onClick = function()
				pick(value)
			end,
		}
	end
	for _, value in ipairs(sorting) do
		AddRow(value)
	end
	if off then
		rows[#rows + 1] = Kit.Spacer()
		AddRow(off)
	end
	return rows
end

-- A timer's labels, one per step of its list (Data.lua): Off, Seconds, Minutes and Hours, or Once per Session.
local function TimerValues(choices)
	local values = {}
	for _, seconds in ipairs(choices) do
		if seconds == 0 then
			values[seconds] = L["MENU_OFF"]
		elseif seconds == Data.ONCE_PER_SESSION then
			values[seconds] = L["ONCE_PER_SESSION"]
		else
			values[seconds] = ns.FormatDuration(seconds)
		end
	end
	return values
end

--[[
    Thanks Delay's one pick list: each delay, and Off (PRAISE_DELAY_OFF). A
    delay switches it on, Off switches it off, and the delay it had is kept.
]]
local PRAISE_DELAY_OFF = 0

local function PraiseDelayValues()
	local values, sorting = { [PRAISE_DELAY_OFF] = L["MENU_OFF"] }, { PRAISE_DELAY_OFF }
	for _, seconds in ipairs(Data.PRAISE_DELAY_CHOICES) do
		values[seconds] = ns.FormatDuration(seconds)
		sorting[#sorting + 1] = seconds
	end
	return values, sorting
end

local function PraiseDelay()
	local settings = Profile().strangers
	if not settings.praiseDelayEnabled then
		return PRAISE_DELAY_OFF
	end
	return ns.NextStepUp(Data.PRAISE_DELAY_CHOICES, settings.praiseDelay)
end

local function WaveCooldownValues()
	local values = {}
	for _, seconds in ipairs(Data.WAVE_COOLDOWN_CHOICES) do
		values[seconds] = seconds == 0 and L["ONCE_PER_SESSION"] or ns.FormatDuration(seconds)
	end
	return values
end

local function WaveCooldown()
	return ns.NextStepUp(Data.WAVE_COOLDOWN_CHOICES, Profile().wave.cooldown)
end

-- "|T icon|t Name" for a spell, and its tooltip.
local function SpellRow(spellId, onClick, extra)
	local name = C_Spell.GetSpellName(spellId) or tostring(spellId)
	local icon = C_Spell.GetSpellTexture(spellId)
	local row = {
		kind = "item",
		left = (icon and ("|T" .. icon .. ":0|t ") or "") .. name,
		leftColor = ns.SPELL_LINK_COLOR,
		tooltip = function(tooltip)
			tooltip:SetSpellByID(spellId)
		end,
		onClick = onClick,
	}
	for key, value in pairs(extra or {}) do
		row[key] = value
	end
	return row, name
end

-- "|T icon|t Name" for a spell, at line height.
local function SpellLabel(spellId)
	local icon = C_Spell.GetSpellTexture(spellId)
	return (icon and ("|T" .. icon .. ":0|t ") or "") .. (C_Spell.GetSpellName(spellId) or tostring(spellId))
end

--[[
    The Drive-By Buffs window's switch, or a gray Closed while its close button
    has it hidden, which a click brings back; then Buffs to Offer, which the
    macro and the window both pick from, counted as offered out of known, with
    its switches in a flyout.
]]
local function ReturnFavorWindowRows(rows)
	local settings = Profile().returnFavor
	if settings.windowEnabled and ns.IsReturnFavorWindowClosed() then
		rows[#rows + 1] = {
			kind = "value",
			left = L["RETURN_FAVOR_MENU_WINDOW"],
			right = L["MENU_CLOSED"],
			rightColor = "MUTED",
			tooltip = Kit.OptionTooltip(L["RETURN_FAVOR_WINDOW_ENABLE"], L["RETURN_FAVOR_WINDOW_ENABLE_DESCRIPTION"]),
			onClick = function()
				ns.ReopenReturnFavorWindow()
			end,
		}
	else
		rows[#rows + 1] = Switch(
			settings,
			"windowEnabled",
			L["RETURN_FAVOR_MENU_WINDOW"],
			L["RETURN_FAVOR_WINDOW_ENABLE"],
			L["RETURN_FAVOR_WINDOW_ENABLE_DESCRIPTION"],
			{
				onClick = function()
					settings.windowEnabled = not settings.windowEnabled
					ns.ReopenReturnFavorWindow()
				end,
			}
		)
	end
	local _, sorting = ns.GetBuffBackChoices()
	rows[#rows + 1] = {
		kind = "value",
		left = L["RETURN_FAVOR_BUFFS"],
		right = #ns.GetReturnFavorBuffs() .. " / " .. #sorting,
		tooltip = Kit.OptionTooltip(L["RETURN_FAVOR_BUFFS"], L["RETURN_FAVOR_BUFFS_DESCRIPTION"]),
		submenu = "returnFavorBuffs",
	}
end

--[[
    Drive-By Buffs' rows, none while it's off, so no row says the window is
    on: who the macro is aimed at (or why it can't be made), then the window's
    switch and Buffs to Offer, then Put Drive-By Buffs on Your Bars until the
    macro is on one. The macro picks its buff for each player, so there is no
    buff to pick here.
]]
function ReturnFavorRows()
	if not ns.IsFeatureOn("buffBack") then
		return nil
	end
	local rows = { { kind = "note", left = ReturnBuffNote() } }
	ReturnFavorWindowRows(rows)
	if ns.ShowsReturnBuffMacroRow() then
		rows[#rows + 1] = {
			kind = "action",
			left = L["RETURN_FAVOR_MACRO_ROW"],
			closes = true,
			onClick = ns.PickUpReturnBuffMacro,
		}
	end
	return rows
end

-- Who the macro is aimed at, or why it can't be made.
function ReturnBuffNote()
	local note
	if ns.IsBuffBackBlockedByMacroCap() then
		note = L["RETURN_BUFF_NO_MACRO_ROOM"]:format(Data.MAX_GLOBAL_MACROS, Data.BUFF_BACK_MACRO)
	else
		local target = ns.GetBuffBackTarget()
		local level = target and ns.GetBuffBackTargetLevel()
		local name = target and ns.ColorNameByClass(ns.GetBuffBackTargetClass(), Ambiguate(target, "short"))
		if level then
			note = L["RETURN_BUFF_MENU_AIMED_LEVEL"]:format(name, level)
		elseif target then
			note = L["RETURN_BUFF_MENU_AIMED"]:format(name)
		else
			note = L["RETURN_BUFF_MENU_NOBODY"]
		end
	end
	return note
end

local function OpenPanel(key)
	ns:OpenOptionsPanel(key)
end

--------------------------------------------------------------------------------
-- Flyouts
--------------------------------------------------------------------------------

local FLYOUTS = {}

-- The Recent Buffs rows: a click ignores the buff on this character.
local function RecentBuffRows()
	local rows = {}
	for _, buff in ipairs(ns.GetRecentBuffs()) do
		if not ns.IsBuffIgnored(buff.spellId) and C_Spell.GetSpellName(buff.spellId) then
			local spellId = buff.spellId
			rows[#rows + 1] = SpellRow(spellId, function()
				ns.SetBuffIgnoredInScope(ns.db.keys.char, spellId, true)
				ns:PrintMessage(
					L["MENU_IGNORED_PRINT"]:format(ns.GetSpellLink(spellId) or C_Spell.GetSpellName(spellId))
				)
			end)
		end
	end
	return rows
end

-- The Ignored Buffs rows: this character's and All Characters', by name; a click stops ignoring the buff in both.
local function IgnoredBuffRows()
	local rows, seen = {}, {}
	for _, scope in ipairs({ ns.db.keys.char, ns.LIST_SCOPE_GLOBAL }) do
		for spellId in pairs(ns.GetIgnoredBuffsForScope(scope) or {}) do
			if not seen[spellId] then
				seen[spellId] = true
				local row, name = SpellRow(spellId, function()
					ns.SetBuffIgnoredInScope(ns.db.keys.char, spellId, false)
					ns.SetBuffIgnoredInScope(ns.LIST_SCOPE_GLOBAL, spellId, false)
					ns:PrintMessage(
						L["MENU_UNIGNORED_PRINT"]:format(
							ns.GetSpellLink(spellId) or C_Spell.GetSpellName(spellId) or ""
						)
					)
				end, { right = Kit.REMOVE_ICON, rightOnHover = true })
				row.sortName = name
				rows[#rows + 1] = row
			end
		end
	end
	table.sort(rows, function(a, b)
		return a.sortName < b.sortName
	end)
	return rows
end

--[[
    Give Thanks: the whisper, the notifications, Dispels & Cures, and the emote
    list, then the limits and the two buff lists, each a flyout of its own so
    this one stays short. The buff lists carry their counts.
]]
function FLYOUTS.giveThanks()
	local settings = Profile().strangers
	if not settings.enabled then
		return {}
	end
	local entries = {}

	entries[#entries + 1] = Kit.Section(L["GIVE_THANKS_WHISPER_HEADER"])
	entries[#entries + 1] = Switch(
		settings,
		"whisperEnabled",
		L["MENU_WHISPER"],
		L["GIVE_THANKS_WHISPER_ENABLE"],
		L["PRAISE_WHISPER_DESCRIPTION"]
	)
	local languages = ns.GetMessageLanguageChoices()
	entries[#entries + 1] = {
		kind = "value",
		left = L["SEND_MESSAGES_IN"],
		right = languages[ns.GetMessageLanguage()],
		submenu = "language",
	}

	entries[#entries + 1] = Kit.Section(L["NOTIFICATIONS_HEADER"])
	entries[#entries + 1] = Switch(
		settings,
		"printEnabled",
		L["MENU_PRINT"],
		L["NOTIFICATIONS_PRINT_ENABLE"],
		L["NOTIFICATIONS_PRINT_DESCRIPTION"]
	)
	entries[#entries + 1] = Switch(
		settings,
		"soundEnabled",
		L["MENU_SOUND"],
		L["NOTIFICATIONS_SOUND_ENABLE"],
		L["NOTIFICATIONS_SOUND_DESCRIPTION"]
	)

	-- Only on the clients that can tell who cleared a debuff off you.
	if ns.DISPELS_AVAILABLE then
		entries[#entries + 1] = Kit.Section(L["MENU_ALSO_THANKS"])
		entries[#entries + 1] = Switch(
			settings,
			"dispelsEnabled",
			L["DISPELS_HEADER"],
			L["DISPELS_ENABLE"],
			L["DISPELS_ENABLE_DESCRIPTION"]
		)
	end

	-- Emotes List: how many are ticked, and the way to the checklist.
	local checked = ns.CountCheckedEmotes(settings.emotes)
	entries[#entries + 1] = Kit.Section(L["TAB_EMOTES_LIST"], L["MENU_CHECKED"]:format(checked), "VALUE")
	entries[#entries + 1] = {
		kind = "action",
		left = L["MENU_CHOOSE_EMOTES"],
		closes = true,
		onClick = function()
			OpenPanel("EmotesList")
		end,
	}

	entries[#entries + 1] = { kind = "submenu", left = L["PRAISE_HEADER"], submenu = "limits" }
	entries[#entries + 1] = {
		kind = "submenu",
		left = L["MENU_RECENT"],
		right = tostring(#RecentBuffRows()),
		rightColor = "VALUE",
		submenu = "recentBuffs",
	}
	entries[#entries + 1] = {
		kind = "submenu",
		left = L["TAB_IGNORED_BUFFS"],
		right = tostring(#IgnoredBuffRows()),
		rightColor = "VALUE",
		submenu = "ignoredBuffs",
	}

	return entries
end

-- Give Thanks' limits: the four timers, each opening its own list.
function FLYOUTS.limits()
	local settings = Profile().strangers
	return {
		{
			kind = "value",
			left = L["GIVE_THANKS_OVERALL_COOLDOWN"],
			right = TimerValues(Data.PRAISE_COOLDOWN_CHOICES)[ns.NextStepUp(
				Data.PRAISE_COOLDOWN_CHOICES,
				settings.praiseCooldown
			)],
			submenu = "praiseCooldown",
		},
		{
			kind = "value",
			left = L["GIVE_THANKS_SOURCE_COOLDOWN"],
			right = TimerValues(Data.SOURCE_COOLDOWN_CHOICES)[ns.NextStepUp(
				Data.SOURCE_COOLDOWN_CHOICES,
				settings.cooldown
			)],
			submenu = "sourceCooldown",
		},
		{
			kind = "value",
			left = L["GIVE_THANKS_MIN_DURATION"],
			right = TimerValues(Data.MIN_DURATION_CHOICES)[ns.NextStepUp(
				Data.MIN_DURATION_CHOICES,
				settings.minBuffDuration
			)],
			submenu = "minDuration",
		},
		{
			kind = "value",
			left = L["MENU_PRAISE_DELAY"],
			right = PraiseDelayValues()[PraiseDelay()],
			tooltip = Kit.OptionTooltip(L["PRAISE_DELAY_ENABLE"], L["PRAISE_DELAY_DESCRIPTION"]),
			submenu = "praiseDelay",
		},
	}
end

-- Recent Buffs: a gray line says what a click does, then the buffs.
function FLYOUTS.recentBuffs()
	local rows = RecentBuffRows()
	if #rows == 0 then
		return { { kind = "note", left = L["MENU_RECENT_EMPTY"] } }
	end
	table.insert(rows, 1, { kind = "note", left = L["MENU_RECENT_HELP"] })
	return rows
end

-- Ignored Buffs: a gray line says what a click does, then the first IGNORED_LIST_MAX by name.
function FLYOUTS.ignoredBuffs()
	local rows = IgnoredBuffRows()
	if #rows == 0 then
		return { { kind = "note", left = L["MENU_IGNORED_EMPTY"] } }
	end
	local entries = { { kind = "note", left = L["MENU_IGNORED_HELP"] } }
	Kit.List(entries, rows, IGNORED_LIST_MAX)
	return entries
end

function FLYOUTS.praiseCooldown()
	local settings = Profile().strangers
	return TimerChoices(
		TimerValues(Data.PRAISE_COOLDOWN_CHOICES),
		Data.PRAISE_COOLDOWN_CHOICES,
		ns.NextStepUp(Data.PRAISE_COOLDOWN_CHOICES, settings.praiseCooldown),
		function(value)
			settings.praiseCooldown = value
		end
	)
end

function FLYOUTS.sourceCooldown()
	local settings = Profile().strangers
	return TimerChoices(
		TimerValues(Data.SOURCE_COOLDOWN_CHOICES),
		Data.SOURCE_COOLDOWN_CHOICES,
		ns.NextStepUp(Data.SOURCE_COOLDOWN_CHOICES, settings.cooldown),
		function(value)
			settings.cooldown = value
		end
	)
end

function FLYOUTS.minDuration()
	local settings = Profile().strangers
	return TimerChoices(
		TimerValues(Data.MIN_DURATION_CHOICES),
		Data.MIN_DURATION_CHOICES,
		ns.NextStepUp(Data.MIN_DURATION_CHOICES, settings.minBuffDuration),
		function(value)
			settings.minBuffDuration = value
		end
	)
end

function FLYOUTS.praiseDelay()
	local settings = Profile().strangers
	local values, sorting = PraiseDelayValues()
	return TimerChoices(values, sorting, PraiseDelay(), function(value)
		settings.praiseDelayEnabled = value ~= PRAISE_DELAY_OFF
		if value ~= PRAISE_DELAY_OFF then
			settings.praiseDelay = value
		end
	end)
end

function FLYOUTS.language()
	local values, sorting = ns.GetMessageLanguageChoices()
	return Choices(values, sorting, ns.GetMessageLanguage(), ns.SetMessageLanguage)
end

-- Drive-By Buffs' Buffs to Offer: one switch per buff this character knows, as on the window's Options line.
function FLYOUTS.returnFavorBuffs()
	local entries = {}
	local _, sorting = ns.GetBuffBackChoices()
	for _, spellId in ipairs(sorting) do
		local offered = ns.IsReturnFavorBuffOffered(spellId)
		entries[#entries + 1] = {
			kind = "toggle",
			left = SpellLabel(spellId),
			on = offered,
			tooltip = function(tooltip)
				tooltip:SetSpellByID(spellId)
			end,
			onClick = function()
				ns.SetReturnFavorBuffOffered(spellId, not offered)
			end,
		}
	end
	return entries
end

--[[
    Good News: who gets it, then this character's class abilities and the
    items, each a switch for the same saved choice as Tracked Abilities.
    Defined everywhere, but only reached where Good News adds its feature.
]]
function FLYOUTS.goodNews()
	local settings = Profile().goodNews
	if not (settings and settings.enabled) then
		return {}
	end
	local entries = {}

	entries[#entries + 1] = Kit.Section(L["GOOD_NEWS_SCOPE"])
	local scopes = { ALWAYS = L["GOOD_NEWS_SCOPE_ALWAYS"], GROUP = L["GOOD_NEWS_SCOPE_GROUP"] }
	-- Anything but ALWAYS reads as GROUP, as the options panel shows it.
	local scope = settings.scope == "ALWAYS" and "ALWAYS" or "GROUP"
	for _, row in
		ipairs(Choices(scopes, Data.GOOD_NEWS_SCOPES, scope, function(value)
			settings.scope = value
		end))
	do
		entries[#entries + 1] = row
	end

	local _, playerClass = UnitClass("player")
	local abilities, items = {}, {}
	for _, info in ipairs(ns.GetGoodNewsRows()) do
		local rowClass = info.row.class
		if not rowClass or rowClass == playerClass then
			local label, sortName = ns.GetGoodNewsRowLabel(info)
			local ids, spellId = info.watchedIds, info.spellIds[1]
			local list = rowClass and abilities or items
			list[#list + 1] = {
				sortName = sortName,
				row = {
					kind = "toggle",
					-- The panel's 16-point icon, at line height here.
					left = (label:gsub(":16|t", ":0|t", 1)),
					on = ns.IsGoodNewsWatched(ids[1]),
					tooltip = function(tooltip)
						tooltip:SetSpellByID(spellId)
					end,
					-- Every ID the row watches is saved, so each rank or variant answers the same.
					onClick = function()
						local value = not ns.IsGoodNewsWatched(ids[1])
						for _, id in ipairs(ids) do
							settings.watched[id] = value
						end
					end,
				},
			}
		end
	end

	local function AddGroup(title, list)
		if #list == 0 then
			return
		end
		table.sort(list, function(a, b)
			return a.sortName < b.sortName
		end)
		entries[#entries + 1] = Kit.Section(title)
		for _, entry in ipairs(list) do
			entries[#entries + 1] = entry.row
		end
	end
	AddGroup(L["TAB_GOOD_NEWS_ABILITIES"], abilities)
	AddGroup(L["GOOD_NEWS_ITEMS"], items)

	return entries
end

-- Wave to Friends: where and how often, then who gets a wave, with the way to the Custom List.
function FLYOUTS.wave()
	local settings = Profile().wave
	if not settings.enabled then
		return {}
	end
	local entries = {}

	entries[#entries + 1] = Kit.Section(L["MENU_WAVE_WHEN"])
	entries[#entries + 1] =
		Switch(settings, "restingOnly", L["WAVE_RESTING_ENABLE"], nil, L["WAVE_RESTING_ENABLE_DESCRIPTION"])
	entries[#entries + 1] = {
		kind = "value",
		left = L["WAVE_COOLDOWN"],
		right = WaveCooldownValues()[WaveCooldown()],
		submenu = "waveCooldown",
	}

	entries[#entries + 1] = Kit.Section(L["MENU_WHO_WAVES"])
	entries[#entries + 1] =
		Switch(settings, "friendsEnabled", L["WAVE_FRIENDS_ENABLE"], nil, L["WAVE_FRIENDS_ENABLE_DESCRIPTION"])
	entries[#entries + 1] = Switch(
		settings,
		"bnetFriends",
		L["WAVE_BNET_ENABLE"],
		nil,
		L["WAVE_BNET_ENABLE_DESCRIPTION"],
		{ disabled = not settings.friendsEnabled }
	)
	entries[#entries + 1] =
		Switch(settings, "myGuildEnabled", L["WAVE_MY_GUILD_ENABLE"], nil, L["WAVE_MY_GUILD_ENABLE_DESCRIPTION"])
	entries[#entries + 1] = Switch(
		settings,
		"customEnabled",
		L["WAVE_TAB_CUSTOM"],
		L["WAVE_CUSTOM_ENABLE"],
		L["WAVE_CUSTOM_ENABLE_DESCRIPTION"]
	)
	-- The names themselves are edited on the options panel's Custom List tab.
	entries[#entries + 1] = {
		kind = "action",
		left = L["MENU_EDIT_CUSTOM"],
		closes = true,
		onClick = function()
			OpenPanel("WaveToFriends")
			if not InCombatLockdown() then
				LibStub("AceConfigDialog-3.0"):SelectGroup(ns.OPTIONS_REGISTRY.WaveToFriends, "custom")
			end
		end,
	}

	return entries
end

function FLYOUTS.waveCooldown()
	local settings = Profile().wave
	return TimerChoices(WaveCooldownValues(), Data.WAVE_COOLDOWN_CHOICES, WaveCooldown(), function(value)
		settings.cooldown = value
	end)
end

--------------------------------------------------------------------------------
-- Main Menu
--------------------------------------------------------------------------------

local function Resolve(feature)
	local node = ns.db[feature.store]
	local path = {}
	for part in string.gmatch(feature.setting, "[^%.]+") do
		path[#path + 1] = part
	end
	for index = 1, #path - 1 do
		node = node[path[index]]
	end
	return node, path[#path]
end

local function BuildMainEntries()
	local entries = {
		{ kind = "header", left = L["ADDON_TITLE"], right = ns.Version },
		Kit.Spacer(),
	}

	for _, feature in ipairs(ns.FEATURES) do
		local block = BLOCKS[feature.setting]
		-- A feature this character can't use (gate) has no block.
		if block and (not feature.gate or feature.gate()) then
			local node, field = Resolve(feature)
			local on = node[field] and true or false
			local state, stateColor = Kit.OnOff(on)
			local macro = block.macro
			Kit.FeatureBlock(entries, {
				key = block.key,
				title = L[feature.name],
				state = state,
				stateColor = stateColor,
				description = macro and L[block.description]:format(macro) or L[block.description],
				rows = block.rows and block.rows(),
				after = block.after and block.after(),
				toggle = {
					name = L[feature.caption],
					desc = L[feature.desc],
					click = block.click,
					-- A feature with apply (its side effects) flips through it, as its Options switch does.
					flip = function()
						if feature.apply then
							feature.apply(not node[field])
						else
							node[field] = not node[field]
						end
					end,
				},
			})
		end
	end

	Kit.OptionsRow(entries, L["MENU_OPTIONS"])
	return entries
end

ns.minimapMenu = Kit.CreateMenu({
	name = ADDON_NAME .. "Menu",
	build = BuildMainEntries,
	flyouts = FLYOUTS,
	afterChange = function()
		ns.RefreshSettings()
	end,
})
