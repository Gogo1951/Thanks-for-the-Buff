local ADDON_NAME, ns = ...
local Data = ns.Data
local L = ns.L

local GetColor = ns.GetColor

--[[
    The emote checklist shared by Give Thanks' Emotes List and Wave to
    Friends' Friends and Guilds tabs: every emote this client offers, grouped
    in Data.EMOTE_GROUPS order (Text, Gesture, Voice, Pose), four checkboxes
    to a line under a yellow header per group.

    Each group is ONE custom AceGUI widget, not one AceConfig toggle per emote.
    AceConfig rebuilds every widget on the page after each click, and ~255
    toggles made every checkbox freeze the screen for a second. The widget makes
    its checkboxes once and keeps them: AceGUI hands the same widget back on
    every page build, so a redraw only re-reads the checked states. A click
    writes to the profile and ends in ns.RefreshSettings(), so the Reset row
    and the menu follow it.
]]

local COLUMNS = 4
local PIXELS_PER_WIDTH = 170 -- AceConfigDialog's pixels per width unit
-- 24, off the spacing scale on purpose: AceGUI's own CheckBox size, fitted to the game's checkbox art.
local CHECK_SIZE = 24
-- Rows and the group heading sit 32 apart, on the spacing scale; each check is centered in its taller row.
local ROW_HEIGHT = 32
local HEADER_HEIGHT = 32
local CHECK_INSET = (ROW_HEIGHT - CHECK_SIZE) / 2
local BOTTOM_PADDING = 8

--[[
    One model per checklist, keyed by grid ID: Give Thanks' Emotes List is
    "strangers", Wave to Friends adds one per tab. Each option's name is
    "<gridId>:<group>", so a recycled widget always finds the model it is being
    drawn for. Set by ns.DefineEmoteGrid; the widget only reads it.
]]
local models = {}
local DEFAULT_GRID_ID = "strangers"

local DEFAULT_EMOTES = {}
for _, data in ipairs(Data.EMOTES) do
	DEFAULT_EMOTES[data.token] = true
end

local function ParseGridName(text)
	local gridId, group = (text or ""):match("^([^:]+):(.+)$")
	if gridId then
		return gridId, group
	end
	return DEFAULT_GRID_ID, text
end

--------------------------------------------------------------------------------
-- Checklist Widget
--------------------------------------------------------------------------------

local AceGUI = LibStub("AceGUI-3.0")
local WIDGET_TYPE, WIDGET_VERSION = ADDON_NAME .. "_EmoteChecklist", 2

local function HeaderText(model, group)
	local key = "EMOTE_GROUP_" .. group:upper()
	local picked, total = model.CountPicked(group)
	return GetColor("TITLE")
		.. L["EMOTE_GROUP_COUNT"]:format(L[key], picked, total)
		.. "|r  "
		.. GetColor("HELP")
		.. L[key .. "_DESCRIPTION"]
		.. "|r"
end

-- The same textures AceGUI's own CheckBox uses, so it matches on every client.
local function CreateCheck(widget)
	local check = CreateFrame("CheckButton", nil, widget.frame)
	check:SetSize(CHECK_SIZE, CHECK_SIZE)
	check:SetNormalTexture("Interface\\Buttons\\UI-CheckBox-Up")
	check:SetPushedTexture("Interface\\Buttons\\UI-CheckBox-Down")
	check:SetHighlightTexture("Interface\\Buttons\\UI-CheckBox-Highlight", "ADD")
	check:SetCheckedTexture("Interface\\Buttons\\UI-CheckBox-Check")

	check.label = check:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	check.label:SetPoint("LEFT", check, "RIGHT", 2, 0)
	check.label:SetJustifyH("LEFT")
	check.label:SetWordWrap(false)

	check:SetScript("OnClick", function(self)
		local model = widget.model
		if not model then
			return
		end
		local checked = self:GetChecked() and true or false
		PlaySound(checked and 856 or 857)
		model.SetChecked(self.entry.token, checked)
		widget.header:SetText(HeaderText(model, widget.group))
		ns.RefreshSettings()
	end)
	return check
end

local methods = {}

function methods:OnAcquire()
	self.group = nil
	self.model = nil
end

--[[
    AceConfigDialog treats the widget as a description and hands it the
    option's name, "<gridId>:<group>". It does so on every page build, so this
    is also the redraw.
]]
function methods:SetText(text)
	local gridId, group = ParseGridName(text)
	self.group = group
	self.model = models[gridId]
	self:Refresh()
end
function methods:SetFontObject() end
function methods:SetImage() end
function methods:SetImageSize() end

function methods:Refresh()
	local model = self.model
	local entries = self.group and model and model.GetEntries(self.group) or {}
	local columnPx = model and model.columnPx or (ns.OPTIONS_ROW_WIDTH * PIXELS_PER_WIDTH / COLUMNS)
	for index, entry in ipairs(entries) do
		local check = self.checks[index] or CreateCheck(self)
		self.checks[index] = check
		local column = (index - 1) % COLUMNS
		local row = math.floor((index - 1) / COLUMNS)
		check:ClearAllPoints()
		check:SetPoint("TOPLEFT", column * columnPx, -(HEADER_HEIGHT + row * ROW_HEIGHT + CHECK_INSET))
		-- The label is part of the button, so clicking the command ticks it too.
		check:SetHitRectInsets(0, -(columnPx - CHECK_SIZE - 8), 0, 0)
		check.label:SetWidth(columnPx - CHECK_SIZE - 8)
		check.entry = entry
		check.label:SetText(entry.command)
		check:SetChecked(model.IsChecked(entry.token))
		check:Show()
	end
	for index = #entries + 1, #self.checks do
		self.checks[index]:Hide()
	end
	self.header:SetText(self.group and model and HeaderText(model, self.group) or "")
	local rows = math.ceil(#entries / COLUMNS)
	self.frame:SetHeight(HEADER_HEIGHT + rows * ROW_HEIGHT + BOTTOM_PADDING)
end

local function Constructor()
	local frame = CreateFrame("Frame", nil, UIParent)
	frame:Hide()
	frame:SetHeight(HEADER_HEIGHT)

	local widget = { frame = frame, type = WIDGET_TYPE, checks = {} }
	for name, method in pairs(methods) do
		widget[name] = method
	end

	widget.header = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	widget.header:SetPoint("TOPLEFT", 0, -2)
	widget.header:SetPoint("RIGHT")
	widget.header:SetJustifyH("LEFT")

	return AceGUI:RegisterAsWidget(widget)
end

AceGUI:RegisterWidgetType(WIDGET_TYPE, Constructor, WIDGET_VERSION)

--------------------------------------------------------------------------------
-- Checklist Options
--------------------------------------------------------------------------------

--[[
    Adds an emote checklist straight into a panel's args, at `order` ..
    `order + 0.1`. `settings` returns the profile subtable the checklist lives
    in. `opts` is optional; with none it is Give Thanks' Emotes List:
      id          the grid ID ("strangers")
      key         the field in settings() holding the token set ("emotes")
      defaults    tokens a Reset puts back, and that an untick stores as false (Data.EMOTES)
      description the line above the grid (EMOTES_GRID_DESCRIPTION)
      width       the width units the grid spreads across (ns.OPTIONS_ROW_WIDTH)
      resetDescription  the Reset row's tooltip (EMOTES_RESET_DESCRIPTION)
]]
function ns.DefineEmoteGrid(args, settings, order, opts)
	opts = opts or {}
	local gridId = opts.id or DEFAULT_GRID_ID
	local key = opts.key or "emotes"
	local defaults = opts.defaults or DEFAULT_EMOTES

	-- Each group's emotes, in the catalog's slash-command order.
	local byGroup = {}
	for _, group in ipairs(Data.EMOTE_GROUPS) do
		byGroup[group] = {}
	end
	for _, entry in ipairs(ns.GetEmoteCatalog()) do
		local group = ns.GetEmoteGroup(entry.token)
		if byGroup[group] then
			table.insert(byGroup[group], entry)
		end
	end

	local model = {
		columnPx = (opts.width or ns.OPTIONS_ROW_WIDTH) * PIXELS_PER_WIDTH / COLUMNS,
	}
	models[gridId] = model

	local function Emotes()
		local emotes = settings()[key]
		if type(emotes) ~= "table" then
			emotes = {}
			settings()[key] = emotes
		end
		return emotes
	end

	function model.GetEntries(group)
		return byGroup[group] or {}
	end

	function model.IsChecked(token)
		return Emotes()[token] and true or false
	end

	function model.CountPicked(group)
		local picked = 0
		for _, entry in ipairs(model.GetEntries(group)) do
			if model.IsChecked(entry.token) then
				picked = picked + 1
			end
		end
		return picked, #model.GetEntries(group)
	end

	function model.SetChecked(token, value)
		local emotes = Emotes()
		--[[
		    An unticked default stores false: left nil, AceDB would fill the
		    default back in at the next login.
		]]
		if value then
			emotes[token] = true
		elseif defaults[token] then
			emotes[token] = false
		else
			emotes[token] = nil
		end
	end

	args.emoteGridDesc = ns.OptionsKit.Desc(opts.description or L["EMOTES_GRID_DESCRIPTION"], order)
	args.emoteGridDescSpacer = ns.OptionsKit.Spacer(order + 0.01)

	for index, group in ipairs(Data.EMOTE_GROUPS) do
		args["emoteGrid_" .. group] = {
			type = "description",
			name = gridId .. ":" .. group,
			dialogControl = WIDGET_TYPE,
			width = "full",
			order = order + 0.02 + index * 0.01,
			-- A flavor with no emotes of a kind shows no empty header for it.
			hidden = #byGroup[group] == 0,
		}
	end

	--[[
	    Reset, on its own row under the grid, gray while the checklist already
	    holds exactly the defaults. It discards every pick at once, so it asks first.
	]]
	local function isDefault()
		local emotes = Emotes()
		for token in pairs(defaults) do
			if not emotes[token] then
				return false
			end
		end
		for token, picked in pairs(emotes) do
			if picked and not defaults[token] then
				return false
			end
		end
		return true
	end
	local reset = ns.OptionsKit.ResetRow(
		order + 0.1,
		nil,
		" ",
		opts.resetDescription or L["EMOTES_RESET_DESCRIPTION"],
		isDefault,
		function()
			local emotes = {}
			for token in pairs(defaults) do
				emotes[token] = true
			end
			settings()[key] = emotes
		end,
		L["EMOTES_RESET_CONFIRM"]
	)
	-- Inside a tab the row has a shorter budget: the caption cell gives up the difference, so the button never wraps.
	if opts.width then
		reset.args.cell1.width = opts.width - ns.OptionsKit.CONTROL_WIDTH
	end
	args.emoteGridReset = reset
end
