local _, ns = ...
local Data = ns.Data
local L = ns.L
local Kit = ns.MenuKit

local GetColor = ns.GetColor

--[[
    The Drive-By Buffs window, "Drive-By Buffs // TFTB": one row per
    stranger who just buffed you (Features/Return-Favor.lua), their first name
    in class color and an icon for each offered buff they're missing. A click
    casts it on them; a right-click takes a stranger off the list (your
    target's row has none). Under the rows,
    Put Drive-By Buffs on Your Bars until the macro is on one, then the Options
    line with Buffs to Offer and Show Macro Reminder. Lifted from Good to Go's Buff Duty window
    (Buff-Duty-Frame.lua, Buff-Duty-Icons.lua, Buff-Duty-Position.lua) and
    drawn on the menu plate by Menu-Kit's window calls (Style Guide → WINDOWS).

    Every icon is a SecureActionButtonTemplate button, since casting from a
    click is protected: its attributes, place and visibility change out of
    combat only. So the window hides as combat starts (a state driver on the
    anchor) and redraws when it ends, and nothing here redraws in combat.

    The Drive-By Buffs macro keeps working whatever the window does; the window
    shows only while someone is listed, Drive-By Buffs and the window's own
    switch are both on, it hasn't been
    closed this session, and Good to Go's Buff Duty isn't listing the same
    strangers (ns.IsReturnFavorWindowOn).
]]

-- The title's Short Name: "Drive-By Buffs // TFTB" (Kit.WindowTitle).
Kit.SetText({ shortName = L["ADDON_SHORT_NAME"] })

local ICON_SIZE = Data.RETURN_FAVOR_ICON_SIZE
local ICON_GAP = 4
local ICON_STEP = ICON_SIZE + ICON_GAP
-- From a name to its first icon.
local NAME_GAP = 16
local TEXT_INSET = Kit.WINDOW_TEXT_INSET
local CLOSE_SIZE = Kit.WINDOW_HEADER_HEIGHT
local TITLE_CLOSE_GAP = 8
-- The icons sit over the rows, so a click on one casts.
local ABOVE_ROWS = 5

-- Folds a burst of buffs into one redraw.
local REFRESH_DELAY = 0.1
--[[
    While the window shows it redraws on a timer: a stranger's time running
    out and a buff landing on whoever you target reach it no other way.
]]
local TICK_SECONDS = 1
-- As Good to Go's Buff Duty: an icon out of range dims to this, checked this often.
local OUT_OF_RANGE_ALPHA = 0.35
local RANGE_SECONDS = 0.5

-- Where the window's top-right corner first appears, left of center, clear of Good to Go's Buff Duty.
local DEFAULT_X, DEFAULT_Y = -192, 160

--------------------------------------------------------------------------------
-- State
--------------------------------------------------------------------------------

local anchor, content, title, macroRow, footer
local rows, usedRows = {}, 0
local icons, usedIcons = {}, 0
local lastSignature
-- The width held while the cursor is over the window, so a cast never slides the icons out from under it.
local heldWidth = 0
local heightWithOptions, heightWithoutOptions
local ticker, rangeTicker
local refreshQueued = false
-- A position change combat held back (a profile switch), applied at the next redraw.
local positionPending = false

--------------------------------------------------------------------------------
-- Position
--------------------------------------------------------------------------------

--[[
    Saved as the top-right corner, so a window that grows or shrinks with the
    list keeps its close button where the player put it.
]]
local function RestorePosition()
	local point = ns.db.profile.returnFavor.point
	anchor:ClearAllPoints()
	if type(point) == "table" and point[1] and point[2] then
		anchor:SetPoint("TOPRIGHT", UIParent, "BOTTOMLEFT", point[1], point[2])
	else
		anchor:SetPoint("TOPRIGHT", UIParent, "CENTER", DEFAULT_X, DEFAULT_Y)
	end
end

local function SavePosition()
	ns.db.profile.returnFavor.point = { anchor:GetRight(), anchor:GetTop() }
end

-- Reset Position, on the panel: out of combat only, since the anchor holds the secure icons.
function ns.ResetReturnFavorPosition()
	if InCombatLockdown() then
		return
	end
	ns.db.profile.returnFavor.point = false
	if anchor then
		RestorePosition()
	end
end

--------------------------------------------------------------------------------
-- Options Line
--------------------------------------------------------------------------------

--[[
    The Options line shows only while the window is active (Style Guide →
    MENUS → Window-Menus); inactive, the window ends at the line above it.
    The anchor holds the secure icons, so its height changes out of combat
    only.
]]
local function ShowOptionsWhenActive()
	if not content then
		return
	end
	local active = Kit.IsWindowActive(content)
	-- The macro row lights only while the window is active, as the kit's own rows do.
	macroRow.highlight:SetAlpha(active and 1 or 0)
	if not heightWithOptions then
		return
	end
	local show = active
	if InCombatLockdown() then
		show = active and anchor:GetHeight() >= heightWithOptions - 0.5
	else
		anchor:SetHeight(active and heightWithOptions or heightWithoutOptions)
	end
	footer:SetShown(show)
end

-- The Options flyout: Buffs to Offer, one switch per buff this character knows, then Show Macro Reminder and TFTB Options.
local function OptionsEntries()
	local entries = { Kit.Section(L["RETURN_FAVOR_BUFFS"]) }
	local _, sorting = ns.GetBuffBackChoices()
	for _, spellId in ipairs(sorting) do
		local icon = C_Spell.GetSpellTexture(spellId)
		local offered = ns.IsReturnFavorBuffOffered(spellId)
		entries[#entries + 1] = {
			kind = "toggle",
			left = (icon and ("|T" .. icon .. ":0|t ") or "") .. (C_Spell.GetSpellName(spellId) or tostring(spellId)),
			on = offered,
			tooltip = function(tooltip)
				tooltip:SetSpellByID(spellId)
			end,
			onClick = function()
				ns.SetReturnFavorBuffOffered(spellId, not offered)
			end,
		}
	end
	local settings = ns.db.profile.returnFavor
	entries[#entries + 1] = Kit.Spacer()
	entries[#entries + 1] = {
		kind = "toggle",
		left = L["RETURN_FAVOR_MACRO_REMINDER"],
		on = settings.macroReminder,
		tooltip = Kit.OptionTooltip(L["RETURN_FAVOR_MACRO_REMINDER"], L["RETURN_FAVOR_MACRO_REMINDER_DESCRIPTION"]),
		onClick = function()
			settings.macroReminder = not settings.macroReminder
			ns.RequestReturnFavorRefresh()
		end,
	}
	Kit.OptionsRow(entries, L["MENU_OPTIONS"])
	return entries
end

--------------------------------------------------------------------------------
-- Icons
--------------------------------------------------------------------------------

--[[
    An icon lights under the cursor, and shows its tooltip, only while the
    window is active, as the window's lines do (Style Guide → WINDOWS). One
    plain frame follows the icon under the cursor, so both come on once a rest
    or a click makes the window active. The click works either way.
]]
local hovered = CreateFrame("Frame")
hovered:Hide()

local function ShowIconTooltip(button)
	local spec = button.spec
	if not spec then
		return
	end
	GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
	GameTooltip:SetSpellByID(spec.spellId)
	GameTooltip:AddLine(" ")
	GameTooltip:AddDoubleLine(
		GetColor("INFO") .. L["RETURN_FAVOR_TOOLTIP_CAST"]:format(spec.targetName) .. "|r",
		GetColor("MUTED") .. L["RETURN_FAVOR_CLICK"] .. "|r"
	)
	-- Your target's row stays while you target them, so its icons offer no Right-Click.
	if not spec.isTarget then
		GameTooltip:AddDoubleLine(
			GetColor("INFO") .. L["RETURN_FAVOR_TOOLTIP_TAKE_OFF"] .. "|r",
			GetColor("MUTED") .. L["MENU_CLICK_RIGHT"] .. "|r"
		)
	end
	GameTooltip:Show()
end

local function MatchHover(button)
	local active = Kit.IsWindowActive(content)
	button:GetHighlightTexture():SetAlpha(active and 1 or 0)
	if active == (button.tooltipShown == true) then
		return
	end
	button.tooltipShown = active
	if active then
		ShowIconTooltip(button)
	elseif GameTooltip:IsOwned(button) then
		GameTooltip:Hide()
	end
end

local function ForgetHover(button)
	button.tooltipShown = nil
	if GameTooltip:IsOwned(button) then
		GameTooltip:Hide()
	end
end

hovered:SetScript("OnUpdate", function(self)
	local button = self.button
	if not (button and button:IsVisible() and button:IsMouseOver()) then
		if button then
			ForgetHover(button)
		end
		self.button = nil
		self:Hide()
		return
	end
	MatchHover(button)
end)

local function OnIconEnter(self)
	self.tooltipShown = nil
	hovered.button = self
	MatchHover(self)
	hovered:Show()
end

local function OnIconLeave(self)
	ForgetHover(self)
	if hovered.button == self then
		hovered.button = nil
		hovered:Hide()
	end
end

-- A left-click notes the cast, so the buff is marked given once it goes off (ns.NoteReturnFavorCast).
local function OnIconPreClick(self, button)
	if button == "LeftButton" and self.spec then
		ns.NoteReturnFavorCast(self.spec)
	end
end

--[[
    Left button only ("type1"): a right-click finds nothing to cast and is
    free for taking the stranger off the list. Buttons hear both halves of a
    click (below), so this answers the up half only. Your target's icons
    take no Right-Click: that row follows your target.
]]
local function OnIconPostClick(self, button, down)
	if button == "RightButton" and not down and self.spec and not self.spec.isTarget then
		ns.DismissFavor(self.spec.guid)
	end
end

local function AcquireIcon()
	usedIcons = usedIcons + 1
	local button = icons[usedIcons]
	if not button then
		button = CreateFrame("Button", nil, content, "SecureActionButtonTemplate")
		button:SetFrameLevel(content:GetFrameLevel() + ABOVE_ROWS)
		button:SetSize(ICON_SIZE, ICON_SIZE)
		--[[
		    Both halves: the secure template acts on the one ActionButtonUseKeyDown
		    names and ignores the other, so registering only "AnyUp" leaves the
		    button dead for anyone casting on key down.
		]]
		button:RegisterForClicks("AnyUp", "AnyDown")
		button.icon = button:CreateTexture(nil, "ARTWORK")
		button.icon:SetAllPoints()
		-- Trims the baked-in border every spell icon carries.
		button.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
		--[[
		    The action bar's own swipe and countdown, as Good to Go's Buff Duty
		    icons have, so a buff on cooldown reads as it would on a bar.
		]]
		button.cooldown = CreateFrame("Cooldown", nil, button, "CooldownFrameTemplate")
		button.cooldown:SetAllPoints()
		button.cooldown:SetHideCountdownNumbers(false)
		-- The template's numbers are sized for a 36-pixel bar button; ours is 20 (Data.RETURN_FAVOR_ICON_SIZE).
		if button.cooldown.SetCountdownFont then
			button.cooldown:SetCountdownFont("GameFontHighlightSmallOutline")
		end
		button:SetHighlightTexture("Interface/Buttons/ButtonHilight-Square", "ADD")
		button:SetScript("OnEnter", OnIconEnter)
		button:SetScript("OnLeave", OnIconLeave)
		button:SetScript("PreClick", OnIconPreClick)
		button:SetScript("PostClick", OnIconPostClick)
		icons[usedIcons] = button
	end
	return button
end

-- Points a button at one stranger's buff: the macro targets them by name and casts the rank they can take.
local function SetIcon(button, spec)
	button.spec = spec
	button.icon:SetTexture(C_Spell.GetSpellTexture(spec.spellId))
	button:SetAttribute("type1", "macro")
	button:SetAttribute("macrotext", spec.macrotext)
	button:Show()
end

local function AcquireRow()
	usedRows = usedRows + 1
	local row = rows[usedRows]
	if not row then
		row = Kit.AddWindowRow(content)
		rows[usedRows] = row
	end
	return row
end

local function ReleaseAll()
	for index = 1, usedRows do
		rows[index]:Hide()
	end
	for index = 1, usedIcons do
		local button = icons[index]
		button:Hide()
		button.spec = nil
		button:SetAttribute("type1", nil)
		button:SetAttribute("macrotext", nil)
	end
	usedRows, usedIcons = 0, 0
end

--------------------------------------------------------------------------------
-- Cooldown and Range
--------------------------------------------------------------------------------

--[[
    What the icons show between redraws, as Good to Go's Buff Duty icons do
    (Buff-Duty-Icon-State.lua): the cooldown swipe, global cooldown included,
    and a fade while the player is out of range. Both touch only alpha and the
    cooldown frame, never the secure attributes. Every rank shares one
    cooldown, so the icon's own spell is enough. A secret value leaves the
    icon as it was rather than erroring.
]]
local function UpdateCooldowns()
	if not (content and content:IsVisible()) then
		return
	end
	for index = 1, usedIcons do
		local button = icons[index]
		local spec = button.spec
		local info = spec and C_Spell.GetSpellCooldown(spec.spellId)
		if info then
			local start, duration = info.startTime, info.duration
			if ns.IsPlain(start) and ns.IsPlain(duration) then
				if start and duration and duration > 0 then
					button.cooldown:SetCooldown(start, duration, info.modRate or 1)
				else
					button.cooldown:Clear()
				end
			end
		elseif spec then
			button.cooldown:Clear()
		end
	end
end

--[[
    Your target is "target"; a stranger is reachable only now and then, as
    your focus or mouseover, and found by GUID. One out of reach can't be
    asked, so their icons stay bright: a wrong fade would hide a buff you
    could cast. The spell's own range first; with no answer, a player out of
    sight reads as out of range. A secret answer reads as in range.
]]
local function InRange(spec, unit)
	if not unit then
		return true
	end
	local name = C_Spell.GetSpellName(spec.spellId)
	if name then
		local inRange = C_Spell.IsSpellInRange(name, unit)
		if ns.IsPlain(inRange) and inRange ~= nil then
			return inRange and true or false
		end
	end
	local visible = UnitIsVisible(unit)
	if ns.IsPlain(visible) and not visible then
		return false
	end
	return true
end

local function UpdateRange()
	if not (content and content:IsVisible()) then
		return
	end
	-- Each listed player is looked up once a pass, however many icons they have.
	local units = {}
	for index = 1, usedIcons do
		local button = icons[index]
		local spec = button.spec
		local inRange = true
		if spec then
			local unit = units[spec.guid]
			if unit == nil then
				unit = spec.isTarget and "target" or ns.GetUnitByGUID(spec.guid) or false
				units[spec.guid] = unit
			end
			inRange = InRange(spec, unit or nil)
		end
		button:SetAlpha(inRange and 1 or OUT_OF_RANGE_ALPHA)
	end
end

local function UpdateIconState()
	UpdateCooldowns()
	UpdateRange()
end

ns.SetEventHandler("SPELL_UPDATE_COOLDOWN", UpdateCooldowns)

--------------------------------------------------------------------------------
-- Render
--------------------------------------------------------------------------------

--[[
    What the window shows, as one string: an unchanged list keeps its buttons
    where they are. A player moving between being your target and being a
    listed stranger counts as a change, since their icons' macro differs.
]]
local function Signature(list, showMacroRow)
	local parts = { showMacroRow and "macro" or "" }
	for _, entry in ipairs(list) do
		parts[#parts + 1] = entry.guid .. "=" .. (entry.class or "")
		for _, spec in ipairs(entry.icons) do
			parts[#parts + 1] = spec.choiceId .. ":" .. spec.macrotext
		end
	end
	return table.concat(parts, "|")
end

local function Render(list)
	local showMacroRow = ns.ShowsReturnBuffMacroRow()
	local signature = Signature(list, showMacroRow)
	if signature == lastSignature and content:IsShown() then
		return
	end
	lastSignature = signature
	if not (content:IsShown() and content:IsMouseOver()) then
		heldWidth = 0
	end
	ReleaseAll()

	-- Every name is measured before any is placed: the window is as wide as its widest line.
	local width = math.ceil(title:GetStringWidth()) + TITLE_CLOSE_GAP + CLOSE_SIZE
	local placed = {}
	for _, entry in ipairs(list) do
		local row = AcquireRow()
		row.left:SetText(ns.ColorNameByClass(entry.class, entry.short))
		local iconsWidth = #entry.icons * ICON_STEP - ICON_GAP
		width = math.max(width, math.ceil(row.left:GetStringWidth()) + NAME_GAP + iconsWidth)
		placed[#placed + 1] = { row = row, icons = entry.icons }
	end
	if showMacroRow then
		width = math.max(width, math.ceil(macroRow.left:GetStringWidth()))
	end
	width = math.max(width, heldWidth)
	heldWidth = width

	local y = -Kit.WINDOW_BODY_TOP
	for _, item in ipairs(placed) do
		y = Kit.PlaceWindowRow(item.row, y)
		item.row:Show()
		local count = #item.icons
		for index, spec in ipairs(item.icons) do
			local button = AcquireIcon()
			button:ClearAllPoints()
			button:SetPoint("RIGHT", item.row, "RIGHT", -TEXT_INSET - (count - index) * ICON_STEP, 0)
			SetIcon(button, spec)
		end
	end
	if showMacroRow then
		y = Kit.PlaceWindowRow(macroRow, y)
		macroRow:Show()
	else
		macroRow:Hide()
	end
	heightWithoutOptions = Kit.WindowHeight(y)
	y = Kit.PlaceOptionsLine(footer, y)
	heightWithOptions = Kit.WindowHeight(y)

	anchor:SetWidth(Kit.WindowWidth(width))
	ShowOptionsWhenActive()
	content:Show()
	UpdateIconState()
end

--------------------------------------------------------------------------------
-- Refresh
--------------------------------------------------------------------------------

local Refresh

local function StartTicker()
	if not ticker then
		ticker = C_Timer.NewTicker(TICK_SECONDS, function()
			Refresh()
		end)
	end
	if not rangeTicker then
		rangeTicker = C_Timer.NewTicker(RANGE_SECONDS, UpdateRange)
	end
end

local function StopTicker()
	if ticker then
		ticker:Cancel()
		ticker = nil
	end
	if rangeTicker then
		rangeTicker:Cancel()
		rangeTicker = nil
	end
end

local function HideWindow()
	StopTicker()
	if not content or InCombatLockdown() then
		return
	end
	if content:IsShown() then
		content:Hide()
	end
	lastSignature = nil
	heldWidth = 0
end

-- The close button: the window hides until the next login or reload, or until it's switched back on, and the list stays (ns.CloseReturnFavorWindow).
local function OnClose()
	if InCombatLockdown() then
		return
	end
	ns.CloseReturnFavorWindow()
	HideWindow()
end

local function CreateWindow()
	if anchor then
		return
	end
	anchor = CreateFrame("Frame", nil, UIParent)
	anchor:SetSize(1, 1)
	anchor:SetMovable(true)
	anchor:SetClampedToScreen(true)
	anchor:SetFrameStrata("MEDIUM")
	-- Its buttons can't change in combat, so the window closes as combat starts.
	RegisterStateDriver(anchor, "visibility", "[combat] hide; show")

	content = CreateFrame("Frame", nil, anchor)
	content:SetAllPoints(anchor)
	-- The menus' dark plate with angled corners, so the window reads as one of them.
	Kit.AddPlate(content)
	content:EnableMouse(true)
	content:RegisterForDrag("LeftButton")
	local moving = false
	content:SetScript("OnDragStart", function()
		if not InCombatLockdown() then
			moving = true
			anchor:StartMoving()
		end
	end)
	--[[
	    StopMovingOrSizing re-anchors to the nearest screen point, so
	    re-applying the saved top-right keeps the close button fixed as the
	    window grows and shrinks.
	]]
	content:SetScript("OnDragStop", function()
		if not moving or InCombatLockdown() then
			return
		end
		moving = false
		anchor:StopMovingOrSizing()
		SavePosition()
		RestorePosition()
	end)

	-- The template's own click hides its parent, which holds the secure icons, so the kit replaces it.
	title = Kit.AddWindowHeader(content, L["TAB_RETURN_BUFF"], OnClose)

	--[[
	    Put Drive-By Buffs on Your Bars: a row above Options, flush with it,
	    shown while ns.ShowsReturnBuffMacroRow says so. A click puts the macro on the cursor
	    (ns.PickUpReturnBuffMacro) and makes the window active. Like the
	    window's other lines it lights only while the window is active.
	]]
	macroRow = Kit.AddWindowRow(content)
	macroRow.left:SetText(GetColor("INFO") .. L["RETURN_FAVOR_MACRO_ROW"] .. "|r")
	macroRow.highlight:Show()
	macroRow:EnableMouse(true)
	macroRow:RegisterForClicks("LeftButtonUp")
	macroRow:SetScript("OnClick", function()
		Kit.FocusWindow(content)
		ns.PickUpReturnBuffMacro()
	end)
	macroRow:Hide()

	footer = Kit.AddOptionsLine(content, L["RETURN_FAVOR_OPTIONS"], OptionsEntries, function()
		ns.RefreshSettings()
	end)
	--[[
	    The kit's focus rows each need a flyout menu (it hovers row.menu when
	    the window turns active), so the macro row stays out of them and
	    ShowOptionsWhenActive lights it instead.
	]]
	macroRow.highlight:SetAlpha(Kit.IsWindowActive(content) and 1 or 0)
	-- The kit shows its edge as the window turns active and hides it as it goes inactive.
	local edge = content.menuKitFocus.edge
	edge:HookScript("OnShow", ShowOptionsWhenActive)
	edge:HookScript("OnHide", ShowOptionsWhenActive)
	content:HookScript("OnShow", ShowOptionsWhenActive)

	RestorePosition()
	content:Hide()
end

function Refresh()
	if not ns.db or InCombatLockdown() then
		return
	end
	if not ns.IsReturnFavorWindowOn() then
		HideWindow()
		return
	end
	local list = ns.BuildReturnFavorRows()
	if #list == 0 then
		HideWindow()
		return
	end
	CreateWindow()
	if positionPending then
		positionPending = false
		RestorePosition()
	end
	--[[
	    A redraw that errors hides the window rather than leave the last one
	    up, its buttons aimed at whoever they named before. The error still
	    reaches the error handler.
	]]
	if not xpcall(Render, geterrorhandler(), list) then
		ReleaseAll()
		HideWindow()
		return
	end
	StartTicker()
end

-- Diagnostics reads this: whether the window is on screen now.
function ns.IsReturnFavorWindowShown()
	return content ~= nil and content:IsVisible() and true or false
end

-- Every trigger funnels through here, so a burst of them costs one redraw.
function ns.RequestReturnFavorRefresh()
	if refreshQueued then
		return
	end
	refreshQueued = true
	C_Timer.After(REFRESH_DELAY, function()
		refreshQueued = false
		Refresh()
	end)
end

-- Core's PLAYER_REGEN_ENABLED handler: the redraw combat held back, or the hide, when it was switched off in combat.
function ns.OnReturnFavorCombatEnd()
	if ns.IsReturnFavorWindowOn() or (content and content:IsShown()) then
		ns.RequestReturnFavorRefresh()
	end
end

-- A profile switch, copy or reset: the window takes the new profile's place and switch.
function ns.ApplyReturnFavorProfile()
	if anchor then
		if InCombatLockdown() then
			positionPending = true
		else
			RestorePosition()
		end
	end
	lastSignature = nil
	ns.RequestReturnFavorRefresh()
end
