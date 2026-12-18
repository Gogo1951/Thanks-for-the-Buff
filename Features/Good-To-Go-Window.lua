local _, ns = ...
local L = ns.L
local Kit = ns.MenuKit

-- luacheck: read globals CLOSE IsMacClient UISpecialFrames

--[[
    The Get Good to Go window, "Get Good to Go // TFTB", opened from the last
    line of Return the Favor's block in the mini-map menu. Top to bottom: what
    Return the Favor is to Good to Go, what else Good to Go does, where to get
    it, its CurseForge link selected in a box that can't be changed, how to
    copy it, and Close.
    Drawn on the menu plate by Menu-Kit's window calls and numbers (Style
    Guide → WINDOWS); Escape closes it too. It holds nothing secure, so it
    stays open in combat. It moves by its title bar and reopens where the
    player left it, saved as its top-center in the profile.
]]

local WIDTH = Kit.WindowWidth(320)
local EDGE = Kit.WINDOW_EDGE
local TEXT_WIDTH = WIDTH - 2 * EDGE
local NEAR = Kit.WINDOW_BUTTON_GAP
local GROUP = Kit.WINDOW_SPACER
local BOX_HEIGHT = 20
-- InputBoxTemplate draws its left cap this far outside the box, so the box starts this far in to line up with the text.
local BOX_CAP = 5
local BUTTON_WIDTH = 128
local BUTTON_HEIGHT = Kit.WINDOW_BUTTON_HEIGHT
-- Where the game shows its first popup.
local TOP_OFFSET = -135

local window

local function RestorePosition(frame)
	local point = ns.db.profile.goodToGoWindow.point
	frame:ClearAllPoints()
	if type(point) == "table" and point[1] and point[2] then
		frame:SetPoint("TOP", UIParent, "BOTTOMLEFT", point[1], point[2])
	else
		frame:SetPoint("TOP", UIParent, "TOP", 0, TOP_OFFSET)
	end
end

local function SavePosition(frame)
	ns.db.profile.goodToGoWindow.point = { (frame:GetLeft() + frame:GetRight()) / 2, frame:GetTop() }
end

-- Reset Position, on the Return the Favor panel, which resets this window with its own.
function ns.ResetGoodToGoWindowPosition()
	ns.db.profile.goodToGoWindow.point = false
	if window then
		RestorePosition(window)
	end
end

local function CreateWindow()
	local frame = CreateFrame("Frame", "TFTBGoodToGoWindow", UIParent)
	frame:SetWidth(WIDTH)
	frame:SetFrameStrata("DIALOG")
	frame:SetToplevel(true)
	frame:SetClampedToScreen(true)
	frame:SetMovable(true)
	frame:EnableMouse(true)
	Kit.AddPlate(frame)
	table.insert(UISpecialFrames, frame:GetName()) -- Escape closes it

	local _, closeButton = Kit.AddWindowHeader(frame, L["GET_GOOD_TO_GO"], function()
		frame:Hide()
	end)

	-- The title bar, from the left edge to the close button: the one place it drags from.
	local titleBar = CreateFrame("Frame", nil, frame)
	titleBar:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
	titleBar:SetPoint("RIGHT", closeButton, "LEFT", 0, 0)
	titleBar:SetHeight(Kit.WINDOW_BODY_TOP)
	titleBar:EnableMouse(true)
	titleBar:RegisterForDrag("LeftButton")
	titleBar:SetScript("OnDragStart", function()
		frame:StartMoving()
	end)
	titleBar:SetScript("OnDragStop", function()
		frame:StopMovingOrSizing()
		SavePosition(frame)
		RestorePosition(frame)
	end)

	frame.about = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	frame.more = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	frame.link = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	frame.hint = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	for _, text in ipairs({ frame.about, frame.more, frame.link, frame.hint }) do
		text:SetWidth(TEXT_WIDTH)
		text:SetJustifyH("LEFT")
	end
	frame.about:SetText(L["GET_GOOD_TO_GO_ABOUT"])
	frame.more:SetText(L["GET_GOOD_TO_GO_MORE"])
	frame.link:SetText(L["GET_GOOD_TO_GO_LINK"])

	local box = CreateFrame("EditBox", nil, frame, "InputBoxTemplate")
	box:SetHeight(BOX_HEIGHT)
	box:SetAutoFocus(false)
	box:SetScript("OnTextChanged", function(self)
		if self:GetText() ~= ns.GOOD_TO_GO_LINKS.CURSEFORGE then
			self:SetText(ns.GOOD_TO_GO_LINKS.CURSEFORGE)
		end
		self:HighlightText()
	end)
	box:SetScript("OnEditFocusGained", function(self)
		self:HighlightText()
	end)
	box:SetScript("OnEnterPressed", function()
		frame:Hide()
	end)
	box:SetScript("OnEscapePressed", function()
		frame:Hide()
	end)
	frame.box = box

	local close = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
	close:SetSize(BUTTON_WIDTH, BUTTON_HEIGHT)
	close:SetText(CLOSE)
	close:SetScript("OnClick", function()
		frame:Hide()
	end)
	frame.close = close

	frame:Hide()
	return frame
end

-- Lays the body out under the title, the copy keys named for this computer, and sizes the window to it.
local function Layout(frame)
	local keys = (IsMacClient and IsMacClient()) and "Cmd+C" or "Ctrl+C"
	frame.hint:SetText(Kit.Color("HELP", L["GET_GOOD_TO_GO_COPY"]:format(keys)))

	local y = -Kit.WINDOW_BUTTON_BODY_TOP
	frame.about:SetPoint("TOPLEFT", frame, "TOPLEFT", EDGE, y)
	y = y - frame.about:GetHeight() - GROUP
	frame.more:SetPoint("TOPLEFT", frame, "TOPLEFT", EDGE, y)
	y = y - frame.more:GetHeight() - GROUP
	frame.link:SetPoint("TOPLEFT", frame, "TOPLEFT", EDGE, y)
	y = y - frame.link:GetHeight() - NEAR
	frame.box:ClearAllPoints()
	frame.box:SetPoint("TOPLEFT", frame, "TOPLEFT", EDGE + BOX_CAP, y)
	frame.box:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -EDGE, y)
	y = y - BOX_HEIGHT - NEAR
	frame.hint:SetPoint("TOPLEFT", frame, "TOPLEFT", EDGE, y)
	y = y - frame.hint:GetHeight() - GROUP
	frame.close:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -EDGE, y)
	y = y - BUTTON_HEIGHT
	frame:SetHeight(Kit.WindowHeight(y, true))
end

function ns.ShowGoodToGoWindow()
	window = window or CreateWindow()
	RestorePosition(window)
	Layout(window)
	window:Show()
	window.box:SetText(ns.GOOD_TO_GO_LINKS.CURSEFORGE)
	window.box:SetFocus()
	window.box:HighlightText()
end
