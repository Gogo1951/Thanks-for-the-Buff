local _, ns = ...
local Data = ns.Data
local L = ns.L
local Kit = ns.OptionsKit

--[[
    "Drive-By Buffs", a panel of its own: an account-wide macro, "- Drive-By
    Buffs", that casts one of your buffs back on the last player outside your
    group who buffed you (Features/Buff-Back.lua). It follows strangers' buffs
    whether or not Give Thanks is on, so it sits beside Give Thanks, not under
    it, and no status line says it waits on Give Thanks. Its one switch, the
    root panel's too, runs the macro and the window alike: off, neither does
    anything and every setting under it is hidden.
]]

-- The switch's tooltip: what it does, then how the macro picks its target and, on clients with spell ranks (Wrath and earlier), its rank.
local function EnableDescription()
	local text = L["RETURN_BUFF_FEATURE_DESCRIPTION"] .. "\n\n" .. L["RETURN_BUFF_HELP"]
	if (ns.EXPANSION or 1) <= 3 then
		text = text .. "\n\n" .. L["RETURN_BUFF_RANK_HELP"]
	end
	return text
end

-- The Example's stand-in until a stranger has buffed this character.
local SAMPLE_TARGET = ns.SAMPLE_NAMES.PRIEST

--[[
    The Drive-By Buffs window's settings, under the macro's: its switch with
    Reset Position beside it (the Get Good to Go window's too), How Long to
    List, Show Macro Reminder (the mini-map menu's row too, so it stays while
    the window is off), then Buffs to Offer, one box per buff this character knows (kept per
    character), which the macro picks from too. A silver line says so while
    Good to Go's Buff Duty is listing these strangers instead, or while the
    window's close button has it hidden. All of it hides while Drive-By Buffs
    is off (`off`).
]]
local function AddWindowOptions(args, off, knowsNone)
	local function settings()
		return ns.db.profile.returnFavor
	end
	local function windowOff()
		return off() or not settings().windowEnabled
	end

	Kit.Section(args, "window", 10, L["RETURN_FAVOR_WINDOW_HEADER"], nil, off)
	args.windowGoodToGo = Kit.StatusLine(function()
		if windowOff() then
			return nil
		end
		if ns.IsGoodToGoListingFavors() then
			return L["RETURN_FAVOR_GOOD_TO_GO"]
		end
		return ns.IsReturnFavorWindowClosed() and L["RETURN_FAVOR_CLOSED"] or nil
	end, 11)
	local reset = {
		type = "execute",
		desc = L["RETURN_FAVOR_RESET_POSITION_DESCRIPTION"],
		disabled = function()
			return InCombatLockdown()
		end,
		-- It puts the Get Good to Go window back too, which has no panel of its own.
		func = function()
			ns.ResetReturnFavorPosition()
			ns.ResetGoodToGoWindowPosition()
		end,
	}
	args.window = Kit.ToggleRow(12, {
		type = "toggle",
		name = L["RETURN_FAVOR_WINDOW_ENABLE"],
		desc = L["RETURN_FAVOR_WINDOW_ENABLE_DESCRIPTION"],
		get = function()
			return settings().windowEnabled
		end,
		set = function(_, value)
			settings().windowEnabled = value
			ns.ReopenReturnFavorWindow()
			ns.RefreshSettings()
		end,
	}, { control = reset })
	args.window.hidden = off
	-- ToggleRow blanks a control's caption; a button keeps its own.
	reset.name = L["RETURN_FAVOR_RESET_POSITION"]

	local seconds = {}
	for _, value in ipairs(Data.RETURN_FAVOR_SECONDS_CHOICES) do
		seconds[value] = ns.FormatDuration(value)
	end
	args.seconds = Kit.LabelRow(13, windowOff, L["RETURN_FAVOR_SECONDS"], {
		type = "select",
		desc = L["RETURN_FAVOR_SECONDS_DESCRIPTION"],
		values = seconds,
		sorting = Data.RETURN_FAVOR_SECONDS_CHOICES,
		get = function()
			return ns.NextStepUp(Data.RETURN_FAVOR_SECONDS_CHOICES, settings().seconds)
		end,
		set = function(_, value)
			settings().seconds = value
			ns.RequestReturnFavorRefresh()
			ns.RefreshSettings()
		end,
	})
	args.macroReminder = Kit.ToggleRow(14, {
		type = "toggle",
		name = L["RETURN_FAVOR_MACRO_REMINDER"],
		desc = L["RETURN_FAVOR_MACRO_REMINDER_DESCRIPTION"],
		get = function()
			return settings().macroReminder
		end,
		set = function(_, value)
			settings().macroReminder = value
			ns.RequestReturnFavorRefresh()
			ns.RefreshSettings()
		end,
	})
	args.macroReminder.hidden = off

	Kit.Section(args, "buffs", 20, L["RETURN_FAVOR_BUFFS"], L["RETURN_FAVOR_BUFFS_DESCRIPTION"], off)
	args.buffsNone = Kit.WarningLine(L["RETURN_BUFF_NONE"], function()
		return not off() and knowsNone()
	end, 21)
	local buffs = { type = "group", name = "", inline = true, order = 22, hidden = off, args = {} }
	local values, sorting = ns.GetBuffBackChoices()
	for index, spellId in ipairs(sorting) do
		buffs.args["buff" .. spellId] = {
			type = "toggle",
			name = values[spellId],
			desc = C_Spell.GetSpellDescription(spellId) or "",
			width = "full",
			order = index,
			get = function()
				return ns.IsReturnFavorBuffOffered(spellId)
			end,
			set = function(_, value)
				ns.SetReturnFavorBuffOffered(spellId, value)
				ns.RefreshSettings()
			end,
		}
	end
	args.buffs = buffs
end

function ns.BuildReturnBuffOptions()
	local function off()
		return not ns.IsFeatureOn("buffBack")
	end
	-- The buff the macro casts now, picked for the last buffer from Buffs to Offer.
	local function pickedSpell()
		return ns.GetBuffBackPick()
	end
	local function knowsNone()
		return #select(2, ns.GetBuffBackChoices()) == 0
	end
	local macro = Kit.Color("TITLE", Data.BUFF_BACK_MACRO)
	local enable = Kit.FeatureSwitch("buffBack.enabled")
	enable.desc = EnableDescription()

	local options = {
		name = L["TAB_RETURN_BUFF"],
		type = "group",
		args = {
			descIntro = Kit.Desc(L["RETURN_BUFF_DESCRIPTION"]:format(macro), 1),
			space0 = Kit.Spacer(2),
			enable = ns.MacroToggleRow(3, enable, Data.BUFF_BACK_MACRO),
			-- With nothing this character can cast, the switch can't make a macro; say why.
			none = Kit.WarningLine(L["RETURN_BUFF_NONE"], function()
				return not off() and knowsNone()
			end, 4),
			-- The macro can't be made while the account's macro slots are full; Pick Up Macro stays gray until then.
			full = Kit.WarningLine(function()
				return L["RETURN_BUFF_NO_MACRO_ROOM"]:format(Data.MAX_GLOBAL_MACROS, Data.BUFF_BACK_MACRO)
			end, ns.IsBuffBackBlockedByMacroCap, 4.5),
			space1 = Kit.Spacer(5, off),
			-- Who the macro would cast on: the last stranger who buffed you, or the house Priest before anyone has.
			example = Kit.Example(7, function()
				return off() or not pickedSpell()
			end, function()
				local target = ns.GetBuffBackTarget()
				local name = target and Ambiguate(target, "short") or SAMPLE_TARGET
				local class = target and ns.GetBuffBackTargetClass()
				if not target then
					name = Kit.Color(Kit.ClassColor("PRIEST"), name)
				elseif class then
					name = Kit.Color(Kit.ClassColor(class), name)
				end
				-- The rank the macro casts at that player's level, named after the link when it isn't your highest.
				local rankId, rankText = ns.GetBuffBackRank(pickedSpell())
				local link = (ns.GetSpellLink(rankId) or "") .. (rankText and (" (" .. rankText .. ")") or "")
				local level = target and ns.GetBuffBackTargetLevel()
				if level then
					return Kit.Tint("TEXT", L["RETURN_BUFF_EXAMPLE_LEVEL"]:format(name, level, link))
				end
				return Kit.Tint("TEXT", L["RETURN_BUFF_EXAMPLE"]:format(name, link))
			end),
		},
	}

	AddWindowOptions(options.args, off, knowsNone)
	return options
end
