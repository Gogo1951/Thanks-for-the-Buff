local L = LibStub("AceLocale-3.0"):NewLocale("TFTB", "enUS", true)
if not L then
	return
end

--------------------------------------------------------------------------------
-- Add-on Identity
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Thanks for the Buff (TFTB)" -- Full Name
L["ADDON_SHORT_NAME"] = "TFTB" -- Short Name

--------------------------------------------------------------------------------
-- Messages
--------------------------------------------------------------------------------

-- System
L["CHAT_LOADED"] =
	"Version %s. Settings (including the option to disable this message) are under Options > AddOns > Thanks for the Buff (TFTB). Enjoying this add-on? Tell a friend, Favorite it on CurseForge, or Star it on GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "As a safety precaution, the Options Interface cannot be opened during combat."

-- Buff print out: the player's name, then the buff they cast on you.
L["MESSAGE_BUFFED"] = "%s buffed you with %s!"
-- %s is the Drive-By Buffs macro's name.
L["MESSAGE_BUFFED_RETURN"] = 'Press your "%s" macro to buff them back.'
-- Dispels & Cures print out: the player's name, then the spell they cleared your debuff with.
L["MESSAGE_CURED"] = "%s cured you with %s!"

-- Thank You Button
L["MESSAGE_SELECT_PLAYER"] = "Target a player first."
L["MESSAGE_CANT_THANK_SELF"] = "You can't thank yourself!"

--------------------------------------------------------------------------------
-- Text Fragments
--------------------------------------------------------------------------------

L["UNKNOWN_SPELL"] = "Unknown Spell"
L["SAMPLE_EXAMPLE"] = "Example"
-- The cooldown choice shared by Give Thanks and Wave to Friends.
L["ONCE_PER_SESSION"] = "Once per Session"

--------------------------------------------------------------------------------
-- Options: Main Panel
--------------------------------------------------------------------------------

L["OPTIONS_WELCOME_TOGGLE"] = "Enable Welcome Message"
L["OPTIONS_WELCOME_DESCRIPTION"] = "Prints a message only you can see when you log in."
L["OPTIONS_ENABLE_MINIMAP"] = "Enable Mini-map Button"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] =
	"Shows the TFTB button on your mini-map. Hovering it opens a menu with everything the button does."
L["OPTIONS_DESCRIPTION"] =
	"Auto thank players who buff you with an emote or whisper, buff them back with one press, tell players what you just cast on them, greet friends and guildmates with a wave, and thank anyone you target with one click."
L["OPTIONS_FEATURES_HEADER"] = "Features"
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/tftb"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Opens the Options Interface for this add-on."

-- Looking for Other Features?
L["OPTIONS_GOOD_TO_GO_HEADER"] = "Looking for Other Features?"
L["OPTIONS_GOOD_TO_GO_DESCRIPTION"] =
	"Some features have moved to our new add-on, Good to Go. Find it on CurseForge or Wago."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Help Thanks for the Buff (TFTB) Level Up"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"This add-on was built by players who love this game and want to make it as fun as possible for everyone. We'll never ask for donations. The real satisfaction comes from knowing our work makes the game a little better for you. If it does, we'd love to hear about it!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Here are a few ways you can help us reach more players."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Share Feedback: Found a bug or have an idea? Let us know on Discord. Your feedback helps us improve the add-on, and pull requests are always welcome."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Tell a Friend: Know someone who might enjoy this add-on? Tell them about it. Word of mouth helps more players discover great add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Favorite on CurseForge: Open the CurseForge link below, sign in, and click the star beneath the Download button. Favorites help more players discover the add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Star on GitHub: Open the GitHub link below, sign in, and click Star in the top right. Stars help the project qualify for more free developer tools."
L["OPTIONS_LEVEL_UP_THANKS"] = "Thanks for choosing Thanks for the Buff (TFTB)!"

L["OPTIONS_FEEDBACK"] = "Feedback & Support"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Feedback & Support Links"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "To copy a link, click its box, then press Ctrl+A and Ctrl+C."
L["OPTIONS_VERSION"] = "Version %s"

--------------------------------------------------------------------------------
-- Options: Give Thanks
--------------------------------------------------------------------------------

L["TAB_GIVE_THANKS"] = "Give Thanks"
L["GIVE_THANKS_ENABLE"] = "Enable Give Thanks"
L["GIVE_THANKS_ENABLE_DESCRIPTION"] = "Turns on thanks for buffs from players outside your group."
L["GIVE_THANKS_DESCRIPTION"] = "Thank players outside your group when they buff you out in the open world."
-- Shown on the Emotes List and Ignored Buffs pages while Give Thanks is off.
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GIVE_THANKS_LIST_PAUSED"] = "%s is off, so this list isn't used. Its switch is on the %s page."

-- Thanks Limits
L["PRAISE_HEADER"] = "Thanks Limits"
L["PRAISE_DESCRIPTION"] = "These hold back both the emote and the whisper, so a wave of buffs never turns into spam."
-- The dropdown values carry the unit, so these labels do not repeat it.
L["GIVE_THANKS_OVERALL_COOLDOWN"] = "Thanks Cooldown"
L["GIVE_THANKS_OVERALL_COOLDOWN_DESCRIPTION"] =
	"Sets the delay between one round of thanks and the next, no matter who buffed you. Set to Off to answer every buff."
L["GIVE_THANKS_SOURCE_COOLDOWN"] = "Same-Player Cooldown"
L["GIVE_THANKS_SOURCE_COOLDOWN_DESCRIPTION"] =
	"Sets the delay between thanks aimed at the same player. Set to Off to answer every buff."
L["GIVE_THANKS_MIN_DURATION"] = "Minimum Buff Duration"
L["GIVE_THANKS_MIN_DURATION_DESCRIPTION"] = "Ignores buffs shorter than this. Set to Off to react to every buff."
L["PRAISE_DELAY_ENABLE"] = "Enable Thanks Delay"
L["PRAISE_DELAY_DESCRIPTION"] =
	"Waits a moment before the whisper and the emote, so your thanks don't land in the same instant as the buff. Notifications are unaffected."
L["PRAISE_DELAY_LENGTH_DESCRIPTION"] = "Sets how long to wait before the whisper and the emote go out."

-- Emotes
L["GIVE_THANKS_EMOTES_DESCRIPTION"] = "Give Thanks sends one of your checked emotes at random."

-- Dispels & Cures
L["DISPELS_HEADER"] = "Dispels & Cures"
L["DISPELS_DESCRIPTION"] = "Thank players outside your group when they clear a debuff off you, the same way as a buff."
-- Follows DISPELS_DESCRIPTION on the one client where it only works out of combat.
L["DISPELS_OUT_OF_COMBAT"] = "Works out of combat only."
L["DISPELS_ENABLE"] = "Enable Dispels & Cures"
L["DISPELS_ENABLE_DESCRIPTION"] = "Thanks a player outside your group who dispels or cures a debuff on you."

-- Give Thanks Whisper
L["GIVE_THANKS_WHISPER_HEADER"] = "Give Thanks Whisper"
L["GIVE_THANKS_WHISPER_ENABLE"] = "Enable Give Thanks Whisper"
L["PRAISE_WHISPER_DESCRIPTION"] = "Whispers a thank-you to the player who buffed you."
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["PRAISE_WHISPER_MESSAGE_DESCRIPTION"] =
	"Sets what TFTB whispers to the player who buffed you. {spell} becomes the buff and {name} their name. Leave it empty to send no whisper."

-- Notifications
L["NOTIFICATIONS_HEADER"] = "Notifications"
L["NOTIFICATIONS_DESCRIPTION"] = "What only you get. A print out, a sound, or both."
L["NOTIFICATIONS_PRINT_ENABLE"] = "Enable Print Outs"
L["NOTIFICATIONS_PRINT_DESCRIPTION"] = "Prints a message only you can see when you receive a buff."
L["NOTIFICATIONS_SOUND_ENABLE"] = "Enable Sound Effects"
L["NOTIFICATIONS_SOUND_DESCRIPTION"] = "Plays a sound when you receive a buff. Only you hear it."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Play this sound now, whether or not the sound is turned on."

--------------------------------------------------------------------------------
-- Options: Good News
--------------------------------------------------------------------------------

L["TAB_GOOD_NEWS"] = "Good News"
L["GOOD_NEWS_ENABLE"] = "Enable Good News"
L["GOOD_NEWS_ENABLE_DESCRIPTION"] = "Turns on a whisper telling players what you just cast on them."
L["GOOD_NEWS_DESCRIPTION"] =
	"Let players know what you just cast on them and, for short buffs, how long it lasts, so they can make the most of it."
L["GOOD_NEWS_SCOPE"] = "Who Gets It"
L["GOOD_NEWS_SCOPE_DESCRIPTION"] =
	"Sets who gets a Good News whisper. Anyone you cast a tracked ability on, or only your party or raid."
L["GOOD_NEWS_SCOPE_ALWAYS"] = "Anyone"
L["GOOD_NEWS_SCOPE_GROUP"] = "Only Group Members"
L["GOOD_NEWS_WHISPER_HEADER"] = "Good News Whisper"
L["GOOD_NEWS_WHISPER_DESCRIPTION"] =
	"What the player you cast on receives. Only the abilities checked under Tracked Abilities send one."
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["GOOD_NEWS_MESSAGE_DESCRIPTION"] =
	"Sets what TFTB whispers to the player you cast on. {spell} becomes what you cast, plus how long it lasts when that's under a minute, and {name} their name. Leave it empty to send no whisper."
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["GOOD_NEWS_TOKENS"] = "Tokens: %s what you cast, %s who got it"

-- Tracked Abilities
L["TAB_GOOD_NEWS_ABILITIES"] = "Tracked Abilities"
L["GOOD_NEWS_ABILITIES_DESCRIPTION"] =
	"Good News whispers about the abilities checked here when you cast them on another player."
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GOOD_NEWS_ABILITIES_PAUSED"] = "%s is off, so nothing is whispered yet. Its switch is on the %s page."
-- The heading over the rows no class owns: scrolls, and abilities cast by a trinket's pet.
L["GOOD_NEWS_ITEMS"] = "Items"

--------------------------------------------------------------------------------
-- Options: Emotes List
--------------------------------------------------------------------------------

L["TAB_EMOTES_LIST"] = "Emotes List"
L["EMOTES_GRID_DESCRIPTION"] =
	"Check the emotes Give Thanks can pick from when a player outside your group buffs you; it uses one at random. Emotes are held back while you're in combat, casting or fishing."

--[[
    The emote checklist, shared by this panel and Wave to Friends' Friends and
    Guilds tabs. Its group keys are EMOTE_GROUP_ plus each Data.EMOTE_GROUPS
    entry, upper-cased.
]]
L["EMOTE_GROUP_COUNT"] = "%s (%d of %d Checked)"
L["EMOTE_GROUP_TEXT"] = "Text"
L["EMOTE_GROUP_TEXT_DESCRIPTION"] = "Shows the emote line only."
L["EMOTE_GROUP_GESTURE"] = "Gesture"
L["EMOTE_GROUP_GESTURE_DESCRIPTION"] = "Plays a short animation."
L["EMOTE_GROUP_VOICE"] = "Voice"
L["EMOTE_GROUP_VOICE_DESCRIPTION"] = "Plays a voice line."
L["EMOTE_GROUP_POSE"] = "Pose"
L["EMOTE_GROUP_POSE_DESCRIPTION"] = "Holds until you move."
L["EMOTES_RESET_DESCRIPTION"] = "Puts the checklist back to the default emotes."
L["EMOTES_RESET_CONFIRM"] = "Reset the emote checklist to the defaults?"

--------------------------------------------------------------------------------
-- Options: Ignored Buffs
--------------------------------------------------------------------------------

L["TAB_IGNORED_BUFFS"] = "Ignored Buffs"
L["IGNORED_BUFFS_DESCRIPTION"] =
	"Buffs on this list never get a thank-you, whoever casts them. You still get your print out and sound."
L["IGNORED_BUFFS_ADD_RECENT"] = "Ignore Recent Buff"
L["IGNORED_BUFFS_ADD_RECENT_DESCRIPTION"] =
	"Adds a buff on you right now, or one another player gave you since you logged in."
-- The first %s is the buff's icon and name, the second the player who cast it.
L["IGNORED_BUFFS_RECENT_FROM"] = "%s, from %s"
L["IGNORED_BUFFS_ADD"] = "Add Buff"
L["IGNORED_BUFFS_ADD_DESCRIPTION"] =
	"Type a spell ID, or Shift + Left-Click a buff's link into the box, then press Enter."
L["IGNORED_BUFFS_EMPTY"] = "No buffs ignored yet. Add one above."
L["IGNORED_BUFFS_REMOVE"] = "Removes this buff from the list."
L["IGNORED_BUFFS_NOT_FOUND"] = "No buff found for %s."
L["IGNORED_BUFFS_ALL_CHARACTERS"] = "All Characters"
L["IGNORED_BUFFS_PROMOTE_DESCRIPTION"] =
	"Moves this buff to the All Characters list, so it's never thanked on any character."

--------------------------------------------------------------------------------
-- Options: Thank You Button
--------------------------------------------------------------------------------

L["TAB_THANK_YOU_BUTTON"] = "Thank You Button"
L["BUTTON_DESCRIPTION"] = "Whisper and emote at your target with a single keypress. Civility, automated."
-- One heading per button, numbered; %d is the button's position in the list.
L["BUTTON_SECTION"] = "Thank You Button %d"
L["BUTTON_EMOTE"] = "Emote"
L["BUTTON_EMOTE_DESCRIPTION"] = "Sets the emote this button performs at your target, or None for no emote."
L["BUTTON_EMOTE_NONE"] = "None"
-- Titles Thank You Button 1's emote checklist.
L["EMOTES_SELECT"] = "Choose Emotes"
L["BUTTON_ICON"] = "Icon"
L["BUTTON_ICON_DESCRIPTION"] = "Sets the icon this button's macro shows in your macro list and on your action bars."
-- The Icon dropdown's first choice, the macros' own icon; every other choice is a picture alone.
L["BUTTON_ICON_DEFAULT"] = "Default"
--[[
    The toggle owns the macro in both directions, so the label is ENABLE rather
    than CREATE. Both strings carry the macro's name: with five buttons stacked,
    "which macro is this one?" should not need a hover.
]]
L["BUTTON_MACRO_ENABLE"] = 'Enable Macro "%s"'
L["BUTTON_MACRO_ENABLE_DESCRIPTION"] = "Creates a macro named %s and deletes it again when you turn this off."
L["BUTTON_PICKUP"] = "Pick Up Macro"
L["BUTTON_PICKUP_DESCRIPTION"] = "Puts the %s macro on your cursor, so you can drop it on an action bar."
-- TRANSLATORS: keep {name} exactly as written; it is the token players type into the whisper.
L["BUTTON_WHISPER_DESCRIPTION"] =
	"Sets what this button whispers to your target. {name} becomes their name. Leave it empty to send no whisper."
-- TRANSLATORS: %s is the token {name}, drawn in blue.
L["BUTTON_TOKENS"] = "Tokens: %s who you're thanking"

--------------------------------------------------------------------------------
-- Options: Drive-By Buffs
--------------------------------------------------------------------------------

L["TAB_RETURN_BUFF"] = "Drive-By Buffs"
-- %s is the macro's name.
L["RETURN_BUFF_DESCRIPTION"] =
	"Buff players in passing. Each time a player outside your group buffs you, the %s macro aims at them, so one press casts your buff back on them."
L["RETURN_BUFF_ENABLE"] = "Enable Drive-By Buffs"
L["RETURN_BUFF_FEATURE_DESCRIPTION"] =
	"Turns on the Drive-By Buffs macro and window. The macro casts your buff on the last player outside your group who buffed you; the window lists the players who did. Turning this off deletes the macro and closes the window."
-- %s is the macro's name.
L["RETURN_BUFF_MENU_SUMMARY"] =
	'One press of your "%s" macro casts your buff on the last player outside your group who buffed you.'
-- %s is the player the macro casts on; %d their level.
L["RETURN_BUFF_MENU_AIMED"] = "Aimed at %s."
L["RETURN_BUFF_MENU_AIMED_LEVEL"] = "Aimed at %s (level %d)."
L["RETURN_BUFF_MENU_NOBODY"] = "Nobody has buffed you lately, so it casts on your target."
-- The first %s is the player who buffed you, %d their level; the last %s is the buff the macro casts on them.
L["RETURN_BUFF_EXAMPLE"] = "%s buffed you last, so the macro casts %s on them."
L["RETURN_BUFF_EXAMPLE_LEVEL"] = "%s (level %d) buffed you last, so the macro casts %s on them."
L["RETURN_BUFF_NONE"] = "This character doesn't know a buff it can cast on other players yet."
-- %d is the account's macro limit; %s the macro's name.
L["RETURN_BUFF_NO_MACRO_ROOM"] = 'Your account-wide macros are full (%d). Delete one to make room for "%s".'
L["RETURN_BUFF_HELP"] =
	"Until someone buffs you, the macro casts on your target. The game doesn't let add-ons change macros in combat, so a buff that lands mid-fight moves the macro once combat ends."
L["RETURN_BUFF_RANK_HELP"] =
	"It casts the highest rank that player's level can take. When TFTB couldn't see their level, it casts your highest rank."
-- The Drive-By Buffs window: its section on the panel, its switch and settings, and its own lines.
L["RETURN_FAVOR_WINDOW_HEADER"] = "Drive-By Buffs Window"
L["RETURN_FAVOR_WINDOW_ENABLE"] = "Show Drive-By Buffs Window"
L["RETURN_FAVOR_WINDOW_ENABLE_DESCRIPTION"] =
	"Lists your target and the strangers who recently buffed you, with the buffs you can give them. Click an icon to cast it on them; Right-Click it to take a stranger off the list."
L["RETURN_FAVOR_RESET_POSITION"] = "Reset Position"
L["RETURN_FAVOR_RESET_POSITION_DESCRIPTION"] =
	"Puts the Drive-By Buffs and Get Good to Go windows back where they first appear."
L["RETURN_FAVOR_SECONDS"] = "How Long to List"
L["RETURN_FAVOR_SECONDS_DESCRIPTION"] = "Sets how long a stranger stays on the list after their last buff."
L["RETURN_FAVOR_BUFFS"] = "Buffs to Offer"
L["RETURN_FAVOR_BUFFS_DESCRIPTION"] =
	"Sets which of your buffs the macro and the window offer. Each player gets only the ones that suit their class and level. Each character keeps its own list."
L["RETURN_FAVOR_GOOD_TO_GO"] = "Good to Go's Buff Duty is listing these players, so this window stays hidden."
L["RETURN_FAVOR_CLOSED"] = "You closed the window. It comes back at your next login, or when you turn this off and on."
-- The window's and the mini-map menu's row that puts the macro on the cursor for an action bar, and its switch.
L["RETURN_FAVOR_MACRO_ROW"] = "Put Drive-By Buffs on Your Bars"
L["RETURN_FAVOR_MACRO_REMINDER"] = "Show Macro Reminder"
L["RETURN_FAVOR_MACRO_REMINDER_DESCRIPTION"] =
	"Shows a row in the window and the mini-map menu for putting the macro on your action bars, until it's on one."
L["RETURN_FAVOR_OPTIONS"] = "Options"
-- An icon's tooltip: CAST is its Click, %s who the cast lands on; TAKE_OFF is its Right-Click; CLICK is the gray hint beside CAST.
L["RETURN_FAVOR_TOOLTIP_CAST"] = "Cast on %s"
L["RETURN_FAVOR_TOOLTIP_TAKE_OFF"] = "Remove from List"
L["RETURN_FAVOR_CLICK"] = "Click"
-- The mini-map menu's switch for the window, under Drive-By Buffs.
L["RETURN_FAVOR_MENU_WINDOW"] = "Window"
-- The mini-map menu's last line under Drive-By Buffs, and the title of the window it opens.
L["GET_GOOD_TO_GO"] = "Get Good to Go"
L["GET_GOOD_TO_GO_ABOUT"] = "Drive-By Buffs is a lightweight version of Buff Duty in Good to Go."
L["GET_GOOD_TO_GO_MORE"] =
	"Want to be raid-ready with less prep? Good to Go keeps your bags stocked, spots missing buffs, and keeps your consumable and spell macros up to date."
-- Sits right above the box holding Good to Go's CurseForge link.
L["GET_GOOD_TO_GO_LINK"] = "Get the full add-on on CurseForge."
-- %s is the copy keys, Ctrl+C or Cmd+C.
L["GET_GOOD_TO_GO_COPY"] = "Press %s to copy the link."

--------------------------------------------------------------------------------
-- Options: Wave to Friends
--------------------------------------------------------------------------------

L["TAB_WAVE_TO_FRIENDS"] = "Wave to Friends"
L["WAVE_ENABLE"] = "Enable Wave to Friends"
L["WAVE_ENABLE_DESCRIPTION"] = "Turns on an emote for friends and guildmates when you mouse over them."
L["WAVE_DESCRIPTION"] = "Greet friends and guildmates with an emote when you mouse over them out in the world."
L["WAVE_RULES"] = "Never your party or raid, and never while you're in combat, casting or fishing."
L["WAVE_RESTING_ENABLE"] = "Only in Town"
L["WAVE_RESTING_ENABLE_DESCRIPTION"] = "Waves only while you are resting, in a town or an inn."
L["WAVE_COOLDOWN"] = "Same-Player Cooldown"
L["WAVE_COOLDOWN_DESCRIPTION"] = "Sets how long before the same player can be greeted again."
-- %s is the default emotes' slash commands, as the client names them.
L["WAVE_EMOTES_RESET_DEFAULTS_DESCRIPTION"] = "Puts the checklist back to %s only."

-- Custom List
L["WAVE_TAB_CUSTOM"] = "Custom List"
L["WAVE_CUSTOM_DESCRIPTION"] =
	"Players who always get their own emote, even over Friends and Guilds. Pick None to never emote at someone."
-- One of these two follows WAVE_CUSTOM_DESCRIPTION: realm clients, then WoW Forever, which has no realms.
L["WAVE_CUSTOM_NAMES_REALM"] = "Name-Realm matches that realm only; a bare name matches any realm."
L["WAVE_CUSTOM_NAMES_FOREVER"] = "A full name matches one character; a first name alone matches everyone with it."
L["WAVE_CUSTOM_ENABLE"] = "Enable Custom List"
L["WAVE_CUSTOM_ENABLE_DESCRIPTION"] = "Uses the names below before Friends and Guilds."
L["WAVE_CUSTOM_OFF_WARNING"] = "The Custom List is off, so nobody below gets their emote."
L["WAVE_CUSTOM_ADD"] = "Add Player"
L["WAVE_CUSTOM_ADD_DESCRIPTION"] = "Type a name or Name-Realm, then press Enter. Separate several names with commas."
L["WAVE_CUSTOM_ADD_DESCRIPTION_FOREVER"] =
	"Type a full name or a first name, then press Enter. Separate several names with commas."
L["WAVE_CUSTOM_EMPTY"] = "No players yet. Add one above."
L["WAVE_CUSTOM_EMOTE_DESCRIPTION"] = "Sets the emote for this player, or None to never emote at them."
L["WAVE_CUSTOM_REMOVE"] = "Removes this player from the list."

-- Friends
L["WAVE_TAB_FRIENDS"] = "Friends"
L["WAVE_FRIENDS_ENABLE"] = "Wave at Friends"
L["WAVE_FRIENDS_ENABLE_DESCRIPTION"] = "Greets characters on your friends list."
L["WAVE_BNET_ENABLE"] = "Include Battle.net Friends"
L["WAVE_BNET_ENABLE_DESCRIPTION"] = "Also greets the characters your Battle.net friends are playing."
L["WAVE_FRIENDS_EMOTES_DESCRIPTION"] = "Check the emotes to pick from for friends; one is used at random."

-- Guilds
L["WAVE_TAB_GUILDS"] = "Guilds"
L["WAVE_MY_GUILD_ENABLE"] = "Wave at My Guild"
L["WAVE_MY_GUILD_ENABLE_DESCRIPTION"] = "Greets members of the guild you are in."
L["WAVE_GUILD_ADD"] = "Add Guild"
L["WAVE_GUILD_ADD_DESCRIPTION"] =
	"Type a guild's name, then press Enter. Separate several guilds with commas. Capitals don't matter."
L["WAVE_GUILDS_EMPTY"] = "No other guilds yet. Add one above."
L["WAVE_GUILD_REMOVE"] = "Removes this guild from the list."
L["WAVE_GUILDS_EMOTES_DESCRIPTION"] = "Check the emotes to pick from for guild members; one is used at random."

--------------------------------------------------------------------------------
-- Options: Whisper Message Row
--------------------------------------------------------------------------------

-- The caption beside every whisper box, on Give Thanks, Good News and each Thank You Button; Give Thanks has several boxes, so its caption is plural.
L["WHISPER_MESSAGE"] = "Whisper Message"
L["WHISPER_MESSAGES"] = "Whisper Messages"
L["WHISPER_RANDOM"] = "One is picked at random; an empty box is skipped."
-- Every Reset row's button, a whisper box's included.
L["OPTIONS_RESET"] = "Reset"
L["WHISPER_MESSAGE_RESET_DESCRIPTION"] = "Resets the whisper message to the default text."
-- Give Thanks' Reset, over its three message boxes.
L["WHISPER_MESSAGES_RESET_DESCRIPTION"] = "Puts the first message back to the default text and clears the other two."
L["WHISPER_MESSAGES_RESET_CONFIRM"] =
	"Reset all three messages? The first goes back to the default text and the other two are cleared."

-- The whisper composer around every editable whisper's box, on Give Thanks and Good News.
L["SEND_MESSAGES_IN"] = "Send Messages In"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"Sets the language TFTB writes in when it messages other players. Picking another language swaps in its default text, unless you've written your own."
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"Added to every message TFTB sends, so other players can tell it came from an add-on."
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["WHISPER_TOKENS"] = "Tokens: %s the buff, %s who cast it"
L["WHISPER_TOO_LONG"] = "Too long, so the default text goes out instead."
L["WHISPER_TEST"] = "Send Test to Me"
L["WHISPER_TEST_DESCRIPTION"] = "Whispers the example to you, so you see it exactly as other players will."

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

-- The words every feature's state and every switch show.
L["MENU_ON"] = "On"
L["MENU_OFF"] = "Off"
-- The Drive-By Buffs Window row while its close button has the window hidden.
L["MENU_CLOSED"] = "Closed"
L["MENU_TOGGLE"] = "Toggle"

-- %d is how many more buffs the list leaves out.
L["MENU_MORE"] = "%d more"

-- The button click that does what a menu row does, gray at the row's right.
L["MENU_CLICK_RIGHT"] = "Right-Click"

-- The menu's Options row.
L["MENU_OPTIONS"] = "TFTB Options"

-- Give Thanks: the switches, named without their Enable.
L["MENU_PRAISE_DELAY"] = "Thanks Delay"
L["MENU_WHISPER"] = "Give Thanks Whisper"
L["MENU_PRINT"] = "Print Outs"
L["MENU_SOUND"] = "Sound Effects"
-- The heading over the Dispels & Cures switch: what else Give Thanks gives thanks for.
L["MENU_ALSO_THANKS"] = "Also Thanks For"

-- %d is how many emotes the Emotes List has checked.
L["MENU_CHECKED"] = "%d Checked"
L["MENU_CHOOSE_EMOTES"] = "Choose Emotes"
L["MENU_RECENT"] = "Recent Buffs"
L["MENU_RECENT_HELP"] = "Click to ignore this buff on this character."
L["MENU_RECENT_EMPTY"] = "No buffs from other players yet."
L["MENU_IGNORED_HELP"] = "Click to stop ignoring this buff."
L["MENU_IGNORED_EMPTY"] = "No buffs ignored yet."

-- %s is the buff's link.
L["MENU_IGNORED_PRINT"] = "%s added to Ignored Buffs."
L["MENU_UNIGNORED_PRINT"] = "%s removed from Ignored Buffs."

-- Wave to Friends.
L["MENU_WAVE_WHEN"] = "When to Wave"
L["MENU_WHO_WAVES"] = "Who Gets a Wave"
L["MENU_EDIT_CUSTOM"] = "Edit Custom List"

--------------------------------------------------------------------------------
-- Defaults
--------------------------------------------------------------------------------

-- The Thank You Button whisper's default, in the client's own language; Give Thanks' and Good News' defaults live in Data/Message-Languages.lua.
L["DEFAULT_WHISPER"] = "Thanks, you're the best! (="
