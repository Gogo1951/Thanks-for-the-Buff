local _, ns = ...
local Data = ns.Data
local L = ns.L
local Kit = ns.OptionsKit

local GetColor = ns.GetColor

--[[
    "Give Thanks" panel -- a helpful buff on you from a player outside
    your group. Sections in order: the Thanks Limits, the Emotes List count with
    its Choose Emotes button, Dispels & Cures (where the client has it), the
    thank-you whisper, the Notifications only you get. The emote checklist is a child panel of its own, Emotes List
    (Options-Emotes-List.lua), since it is by far the longest.
]]

--------------------------------------------------------------------------------
-- Timer Dropdowns
--------------------------------------------------------------------------------

--[[
    A timer dropdown over one slice of the standard list of times (Data.lua),
    labeled in Seconds, Minutes and Hours by ns.FormatDuration, with 0 as Off.

    `get` shows ns.NextStepUp of what is stored rather than the stored value
    itself. AceConfig renders a select whose value is missing from `values` as
    an empty box, so a value that isn't on the list shows as the next step up;
    the stored number is left alone until the player picks.
]]
local function DefineTimerSelect(settings, key, desc, choices)
	return {
		type = "select",
		desc = desc,
		sorting = choices,
		values = function()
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
		end,
		get = function()
			return ns.NextStepUp(choices, settings()[key])
		end,
		set = function(_, value)
			settings()[key] = value
			ns.RefreshSettings()
		end,
	}
end

--------------------------------------------------------------------------------
-- Example Lines
--------------------------------------------------------------------------------

-- The class whose spell the sample names (Arcane Intellect), so the buffer's name and color agree with it.
local SAMPLE_CLASS = "MAGE"

--[[
    The whisper section's sample: the buff the panels always show (Arcane
    Intellect) and the Mage who cast it, so the Example line, the Too Long
    check and Send Test to Me all measure and send the same message.
]]
local function SampleLink()
	return ns.GetSpellLink(ns.GAME_IDS.SAMPLE_BUFF_SPELL_ID) or ""
end

local function SampleBuffer()
	return ns.SAMPLE_NAMES[SAMPLE_CLASS]
end

-- The thank-you whisper's composer (ns.DefineWhisperComposer), following the whisper toggle.
local function DefineWhisperComposer(args, settings, order)
	ns.DefineWhisperComposer(args, {
		settings = settings,
		hidden = function()
			return not settings().whisperEnabled
		end,
		default = ns.GetDefaultThanksWhisper,
		fill = function(text)
			return ns.FillThanksWhisper(text, SampleLink(), SampleBuffer())
		end,
		build = function(text)
			return ns:BuildThanksWhisper(text, SampleLink(), SampleBuffer())
		end,
		test = function(text)
			ns:WhisperThanksTest(text, SampleLink(), SampleBuffer())
		end,
		tokens = function()
			local info, help = GetColor("INFO"), GetColor("HELP")
			return L["WHISPER_TOKENS"]:format(info .. "{spell}" .. help, info .. "{name}" .. help)
		end,
		description = L["PRAISE_WHISPER_MESSAGE_DESCRIPTION"],
		-- Up to three boxes; each whisper picks one of the filled ones at random.
		extraFields = { "whisperMessage2", "whisperMessage3" },
		labelCaption = L["WHISPER_MESSAGES"],
		tokensSuffix = "\n" .. L["WHISPER_RANDOM"],
	}, order)
end

--------------------------------------------------------------------------------
-- Praise & Notification Controls
--------------------------------------------------------------------------------

--[[
    The reaction switches: the whisper, praise the other player sees, and the
    print and the sound only you get. The emotes are a checklist of their own
    (Options/Options-Emote-Grid.lua). Every switch reads and writes
    ns.db.profile.strangers.
]]
local function Switch(setting, name, desc)
	return {
		type = "toggle",
		name = name,
		desc = desc,
		width = "full",
		get = Kit.Get("profile", "strangers." .. setting),
		set = Kit.Set("profile", "strangers." .. setting),
	}
end

--[[
    Thanks Delay's length. Its labels come from the client's own duration
    strings (ns.FormatDuration), so "2 seconds" reads correctly in every
    language without TFTB shipping a string per length.
    Data.PRAISE_DELAY_CHOICES doubles as the display order.
]]
local function DefinePraiseDelaySelect()
	return {
		type = "select",
		desc = L["PRAISE_DELAY_LENGTH_DESCRIPTION"],
		sorting = Data.PRAISE_DELAY_CHOICES,
		values = function()
			local values = {}
			for _, seconds in ipairs(Data.PRAISE_DELAY_CHOICES) do
				values[seconds] = ns.FormatDuration(seconds)
			end
			return values
		end,
		get = function()
			return ns.NextStepUp(Data.PRAISE_DELAY_CHOICES, ns.db.profile.strangers.praiseDelay)
		end,
		set = Kit.Set("profile", "strangers.praiseDelay"),
	}
end

--------------------------------------------------------------------------------
-- Dispels & Cures
--------------------------------------------------------------------------------

local function NoDispels()
	return not ns.DISPELS_AVAILABLE
end

-- WoW Forever pairs a cast with a debuff leaving you, which only works out of combat, so its description says so.
local function DispelsDescription()
	if ns.DISPELS_FROM_CASTS then
		return L["DISPELS_DESCRIPTION"] .. " " .. L["DISPELS_OUT_OF_COMBAT"]
	end
	return L["DISPELS_DESCRIPTION"]
end

--------------------------------------------------------------------------------
-- Options Table
--------------------------------------------------------------------------------

function ns.BuildGiveThanksOptions()
	local function settings()
		return ns.db.profile.strangers
	end

	-- A Thanks Limits row: caption and a timer dropdown over its own list.
	local function LimitRow(order, captionKey, key, choices)
		local desc = L[captionKey .. "_DESCRIPTION"]
		return Kit.LabelRow(order, nil, L[captionKey], DefineTimerSelect(settings, key, desc, choices))
	end

	local options = {
		name = L["TAB_GIVE_THANKS"],
		type = "group",
		args = {
			descIntro = Kit.Desc(L["GIVE_THANKS_DESCRIPTION"], 1),
			space0 = Kit.Spacer(2),

			--[[
			    Master switch: everything below it hides when off, and the feature
			    itself stops -- see the `enabled` gate in Praise. Its twin sits in
			    the General panel's Features section.
			]]
			enable = Kit.FeatureSwitch("strangers.enabled", 2.5),
			enableSpacer = Kit.Spacer(2.6),

			headerPraise = Kit.Header(L["PRAISE_HEADER"], 3),
			space1 = Kit.Spacer(4),
			descPraise = Kit.Desc(L["PRAISE_DESCRIPTION"], 4.3),
			spacePraise = Kit.Spacer(4.6),
			-- The limits come first: they hold back the emote and the whisper alike.
			praiseCooldownStrangers = LimitRow(
				11,
				"GIVE_THANKS_OVERALL_COOLDOWN",
				"praiseCooldown",
				Data.PRAISE_COOLDOWN_CHOICES
			),
			space4 = Kit.Spacer(12),
			cooldownStrangers = LimitRow(13, "GIVE_THANKS_SOURCE_COOLDOWN", "cooldown", Data.SOURCE_COOLDOWN_CHOICES),
			space5 = Kit.Spacer(14),
			minDurationStrangers = LimitRow(
				15,
				"GIVE_THANKS_MIN_DURATION",
				"minBuffDuration",
				Data.MIN_DURATION_CHOICES
			),
			space6 = Kit.Spacer(16),
			--[[
			    Thanks Delay closes the section, its length beside it while it is on.
			    The delay holds back the whisper and the emote only: the print and the
			    sound are your own heads-up and stay instant.
			]]
			praiseDelayStrangers = Kit.ToggleRow(
				17,
				Switch("praiseDelayEnabled", L["PRAISE_DELAY_ENABLE"], L["PRAISE_DELAY_DESCRIPTION"]),
				{ control = DefinePraiseDelaySelect() }
			),
			space7 = Kit.Spacer(19),

			-- How many emotes are checked; the checklist itself is the Emotes List child panel.
			emotesHeader = Kit.Header(L["TAB_EMOTES_LIST"], 30),
			emotesSpace1 = Kit.Spacer(30.1),
			emotesDesc = Kit.Desc(L["GIVE_THANKS_EMOTES_DESCRIPTION"], 30.2),
			emotesSpace2 = Kit.Spacer(30.3),
			emotesButton = Kit.ButtonRow(30.4, nil, {
				type = "execute",
				name = L["MENU_CHOOSE_EMOTES"],
				func = function()
					ns:OpenOptionsPanel("EmotesList")
				end,
			}, Kit.Color("VALUE", L["MENU_CHECKED"]:format(ns.CountCheckedEmotes(settings().emotes)))),
			emotesSpace3 = Kit.Spacer(30.5),

			--[[
			    Dispels & Cures: the same thanks for a stranger who clears a debuff
			    off you. Only on the clients that can tell who did (ns.DISPELS_AVAILABLE).
			]]
			dispelsHeader = Kit.Header(L["DISPELS_HEADER"], 35, NoDispels),
			dispelsSpace1 = Kit.Spacer(35.1, NoDispels),
			dispelsDesc = Kit.Desc(DispelsDescription(), 35.2, NoDispels),
			dispelsSpace2 = Kit.Spacer(35.3, NoDispels),
			dispelsStrangers = Kit.ToggleRow(
				35.4,
				Switch("dispelsEnabled", L["DISPELS_ENABLE"], L["DISPELS_ENABLE_DESCRIPTION"]),
				{ hidden = NoDispels }
			),
			dispelsSpace3 = Kit.Spacer(35.5, NoDispels),

			headerWhispers = Kit.Header(L["GIVE_THANKS_WHISPER_HEADER"], 40),
			spaceWhispers = Kit.Spacer(40.5),
			whisperStrangers = Kit.ToggleRow(
				41,
				Switch("whisperEnabled", L["GIVE_THANKS_WHISPER_ENABLE"], L["PRAISE_WHISPER_DESCRIPTION"])
			),
			-- 41.1 through 41.46 belong to the whisper composer, added below.
			whisperComposerSpacer = Kit.Spacer(41.05, function()
				return not settings().whisperEnabled
			end),
			spaceAfterWhispers = Kit.Spacer(42),

			headerNotifications = Kit.Header(L["NOTIFICATIONS_HEADER"], 50),
			space8 = Kit.Spacer(51),
			descNotifications = Kit.Desc(L["NOTIFICATIONS_DESCRIPTION"], 51.3),
			spaceNotifications = Kit.Spacer(51.6),
			printStrangers = Kit.ToggleRow(
				52,
				Switch("printEnabled", L["NOTIFICATIONS_PRINT_ENABLE"], L["NOTIFICATIONS_PRINT_DESCRIPTION"])
			),
			printExample = Kit.Example(52.6, function()
				return not settings().printEnabled
			end, function()
				local link = ns.GetSpellLink(ns.GAME_IDS.SAMPLE_BUFF_SPELL_ID) or ""
				return Kit.PrintedLine(
					ns.GetPrintPrefix() .. ns:BuildStrangerMessage(SAMPLE_CLASS, ns.SAMPLE_NAMES[SAMPLE_CLASS], link)
				)
			end),
			space9 = Kit.Spacer(53),
			-- The speaker previews the sound beside its switch.
			soundStrangers = Kit.ToggleRow(
				54,
				Switch("soundEnabled", L["NOTIFICATIONS_SOUND_ENABLE"], L["NOTIFICATIONS_SOUND_DESCRIPTION"]),
				{ preview = Kit.SoundPreview(ns.PlayBuffSound) }
			),
			spaceAfterNotifications = Kit.Spacer(56),
		},
	}

	DefineWhisperComposer(options.args, settings, 41.1)

	-- Intro text and the switch itself stay; everything else follows the switch.
	Kit.HideAllExcept(options.args, function()
		return not settings().enabled
	end, { "descIntro", "space0", "enable" })

	return options
end
