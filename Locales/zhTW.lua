local L = LibStub("AceLocale-3.0"):NewLocale("TFTB", "zhTW")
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
	"版本 %s。設定（包括關閉此訊息的選項）位於 選項 > 插件 > Thanks for the Buff (TFTB)。喜歡這個插件嗎？告訴你的朋友，在 CurseForge 上收藏它，或在 GitHub 上點個 Star。(="
L["CHAT_OPTIONS_IN_COMBAT"] = "基於安全考量，戰鬥中無法打開選項介面。"

-- Buff print out: the player's name, then the buff they cast on you.
L["MESSAGE_BUFFED"] = "%s 給你施放了 %s！"
-- %s is the Drive-By Buffs macro's name.
L["MESSAGE_BUFFED_RETURN"] = '按下你的 "%s" 巨集即可回贈增益。'
-- Dispels & Cures print out: the player's name, then the spell they cleared your debuff with.
L["MESSAGE_CURED"] = "%s 用 %s 為你驅散了減益！"

-- Thank You Button
L["MESSAGE_SELECT_PLAYER"] = "請先以一名玩家為目標。"
L["MESSAGE_CANT_THANK_SELF"] = "你不能感謝自己！"

--------------------------------------------------------------------------------
-- Text Fragments
--------------------------------------------------------------------------------

L["UNKNOWN_SPELL"] = "未知法術"
L["SAMPLE_EXAMPLE"] = "範例"
-- The cooldown choice shared by Give Thanks and Wave to Friends.
L["ONCE_PER_SESSION"] = "每次登入一次"

--------------------------------------------------------------------------------
-- Options: Main Panel
--------------------------------------------------------------------------------

L["OPTIONS_WELCOME_TOGGLE"] = "啟用歡迎訊息"
L["OPTIONS_WELCOME_DESCRIPTION"] = "登入時顯示一則只有你能看到的訊息。"
L["OPTIONS_ENABLE_MINIMAP"] = "啟用小地圖按鈕"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] =
	"在小地圖上顯示 TFTB 按鈕。滑鼠移到上面會開啟選單，列出按鈕的所有功能。"
L["OPTIONS_DESCRIPTION"] =
	"自動用表情或密語感謝為你施加增益的玩家，一鍵為他們回贈增益，告訴玩家你剛剛對他們施放了什麼，向好友和公會成員揮手問候，點一下就能感謝你選取的任何人。"
L["OPTIONS_FEATURES_HEADER"] = "功能"
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/tftb"
L["OPTIONS_COMMAND_DESCRIPTION"] = "打開此插件的選項介面。"

-- Looking for Other Features?
L["OPTIONS_GOOD_TO_GO_HEADER"] = "在找其他功能嗎？"
L["OPTIONS_GOOD_TO_GO_DESCRIPTION"] =
	"部分功能已移到我們的新插件 Good to Go 中。可在 CurseForge 或 Wago 上找到它。"

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "幫助 Thanks for the Buff (TFTB) 升級"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"這個插件由熱愛這款遊戲、希望讓每個人都盡可能玩得開心的玩家打造。我們永遠不會請求捐款。真正的滿足感來自於知道我們的成果讓你的遊戲變得更好一點。如果確實如此，我們很想聽聽你的感受！"
L["OPTIONS_LEVEL_UP_WAYS"] = "以下幾種方式可以幫助我們接觸更多玩家。"
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 分享回饋：發現了錯誤或有新點子？請在 Discord 上告訴我們。你的回饋能幫助我們改進插件，也隨時歡迎提交拉取請求。"
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 告訴朋友：認識可能會喜歡這個插件的人嗎？跟他們說說吧。口耳相傳能幫助更多玩家發現優秀的插件。"
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• 在 CurseForge 上收藏：開啟下方的 CurseForge 連結，登入後點擊 Download 按鈕下方的星號。收藏能幫助更多玩家發現這個插件。"
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• 在 GitHub 上點 Star：開啟下方的 GitHub 連結，登入後點擊右上角的 Star。Star 能幫助專案取得更多免費開發者工具的使用資格。"
L["OPTIONS_LEVEL_UP_THANKS"] = "感謝你選擇 Thanks for the Buff (TFTB)！"

L["OPTIONS_FEEDBACK"] = "回饋與支援"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "回饋與支援連結"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "要複製連結，請點擊對應的輸入框，然後按 Ctrl+A 和 Ctrl+C。"
L["OPTIONS_VERSION"] = "版本 %s"

--------------------------------------------------------------------------------
-- Options: Give Thanks
--------------------------------------------------------------------------------

L["TAB_GIVE_THANKS"] = "致謝"
L["GIVE_THANKS_ENABLE"] = "啟用致謝"
L["GIVE_THANKS_ENABLE_DESCRIPTION"] = "開啟對隊伍外玩家所施增益的感謝。"
L["GIVE_THANKS_DESCRIPTION"] = "在開放世界中，感謝隊伍外的玩家為你施放的增益。"
-- Shown on the Emotes List and Ignored Buffs pages while Give Thanks is off.
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GIVE_THANKS_LIST_PAUSED"] = '%s已關閉，因此不會使用此清單。它的開關在"%s"頁面。'

-- Thanks Limits
L["PRAISE_HEADER"] = "感謝限制"
L["PRAISE_DESCRIPTION"] = "這些設定會同時限制表情和密語，即使增益接踵而至也不會洗頻。"
-- The dropdown values carry the unit, so these labels do not repeat it.
L["GIVE_THANKS_OVERALL_COOLDOWN"] = "感謝冷卻時間"
L["GIVE_THANKS_OVERALL_COOLDOWN_DESCRIPTION"] =
	'設定兩輪感謝之間的間隔，無論增益來自誰。設為"關閉"則對每個增益都表示感謝。'
L["GIVE_THANKS_SOURCE_COOLDOWN"] = "同一玩家冷卻時間"
L["GIVE_THANKS_SOURCE_COOLDOWN_DESCRIPTION"] =
	'設定對同一名玩家兩次感謝之間的間隔。設為"關閉"則對每個增益都表示感謝。'
L["GIVE_THANKS_MIN_DURATION"] = "最短增益持續時間"
L["GIVE_THANKS_MIN_DURATION_DESCRIPTION"] =
	'忽略持續時間短於此值的增益。設為"關閉"則對每個增益都作出反應。'
L["PRAISE_DELAY_ENABLE"] = "啟用感謝延遲"
L["PRAISE_DELAY_DESCRIPTION"] =
	"在發送密語和表情前稍作等待，避免你的感謝與增益在同一瞬間出現。通知不受影響。"
L["PRAISE_DELAY_LENGTH_DESCRIPTION"] = "設定發送密語和表情前的等待時間。"

-- Emotes
L["GIVE_THANKS_EMOTES_DESCRIPTION"] = "致謝會從你勾選的表情中隨機發送一個。"

-- Dispels & Cures
L["DISPELS_HEADER"] = "驅散與治療"
L["DISPELS_DESCRIPTION"] = "隊伍外的玩家為你移除減益效果時，像對待增益一樣感謝他們。"
-- Follows DISPELS_DESCRIPTION on the one client where it only works out of combat.
L["DISPELS_OUT_OF_COMBAT"] = "僅在非戰鬥狀態下生效。"
L["DISPELS_ENABLE"] = "啟用驅散與治療"
L["DISPELS_ENABLE_DESCRIPTION"] = "感謝為你驅散或治療減益效果的隊伍外玩家。"

-- Give Thanks Whisper
L["GIVE_THANKS_WHISPER_HEADER"] = "致謝密語"
L["GIVE_THANKS_WHISPER_ENABLE"] = "啟用致謝密語"
L["PRAISE_WHISPER_DESCRIPTION"] = "向為你施加增益的玩家密語致謝。"
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["PRAISE_WHISPER_MESSAGE_DESCRIPTION"] =
	"設定 TFTB 向為你施加增益的玩家發送的密語。{spell} 會替換為該增益，{name} 會替換為該玩家的名字。留空則不發送密語。"

-- Notifications
L["NOTIFICATIONS_HEADER"] = "通知"
L["NOTIFICATIONS_DESCRIPTION"] = "只有你會收到的內容。一則文字提示、一段音效，或兩者兼有。"
L["NOTIFICATIONS_PRINT_ENABLE"] = "啟用文字提示"
L["NOTIFICATIONS_PRINT_DESCRIPTION"] = "獲得增益時，顯示一則只有你能看到的訊息。"
L["NOTIFICATIONS_SOUND_ENABLE"] = "啟用音效"
L["NOTIFICATIONS_SOUND_DESCRIPTION"] = "獲得增益時播放音效。只有你能聽到。"
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "立即播放此音效，無論音效是否開啟。"

--------------------------------------------------------------------------------
-- Options: Good News
--------------------------------------------------------------------------------

L["TAB_GOOD_NEWS"] = "好消息"
L["GOOD_NEWS_ENABLE"] = "啟用好消息"
L["GOOD_NEWS_ENABLE_DESCRIPTION"] = "開啟一則密語，告訴玩家你剛剛對他們施放了什麼。"
L["GOOD_NEWS_DESCRIPTION"] =
	"告訴玩家你剛剛對他們施放了什麼，短時增益還會告知持續多久，讓他們充分利用。"
L["GOOD_NEWS_SCOPE"] = "接收者"
L["GOOD_NEWS_SCOPE_DESCRIPTION"] =
	"設定誰會收到好消息密語。可以是你對其施放追蹤技能的任何人，也可以僅限你的隊伍或團隊。"
L["GOOD_NEWS_SCOPE_ALWAYS"] = "任何人"
L["GOOD_NEWS_SCOPE_GROUP"] = "僅隊伍或團隊成員"
L["GOOD_NEWS_WHISPER_HEADER"] = "好消息密語"
L["GOOD_NEWS_WHISPER_DESCRIPTION"] =
	"你的施放對象收到的內容。只有在追蹤的技能中勾選的技能才會發送密語。"
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["GOOD_NEWS_MESSAGE_DESCRIPTION"] =
	"設定 TFTB 向你的施放對象發送的密語。{spell} 會替換為你施放的內容，持續時間不足一分鐘時還會附上持續時間，{name} 會替換為該玩家的名字。留空則不發送密語。"
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["GOOD_NEWS_TOKENS"] = "預留位置：%s 你施放的內容，%s 接收者"

-- Tracked Abilities
L["TAB_GOOD_NEWS_ABILITIES"] = "追蹤的技能"
L["GOOD_NEWS_ABILITIES_DESCRIPTION"] =
	"當你對其他玩家施放此處勾選的技能時，好消息會發送密語告知。"
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GOOD_NEWS_ABILITIES_PAUSED"] = '%s已關閉，因此暫不發送任何密語。它的開關在"%s"頁面。'
-- The heading over the rows no class owns: scrolls, and abilities cast by a trinket's pet.
L["GOOD_NEWS_ITEMS"] = "物品"

--------------------------------------------------------------------------------
-- Options: Emotes List
--------------------------------------------------------------------------------

L["TAB_EMOTES_LIST"] = "表情清單"
L["EMOTES_GRID_DESCRIPTION"] =
	"勾選隊伍外玩家為你施加增益時致謝功能可以使用的表情，它會隨機選用一個。戰鬥中、施法或釣魚時會暫緩發送表情。"

--[[
    The emote checklist, shared by this panel and Wave to Friends' Friends and
    Guilds tabs. Its group keys are EMOTE_GROUP_ plus each Data.EMOTE_GROUPS
    entry, upper-cased.
]]
L["EMOTE_GROUP_COUNT"] = "%s（已勾選 %d/%d）"
L["EMOTE_GROUP_TEXT"] = "文字"
L["EMOTE_GROUP_TEXT_DESCRIPTION"] = "只顯示表情文字。"
L["EMOTE_GROUP_GESTURE"] = "動作"
L["EMOTE_GROUP_GESTURE_DESCRIPTION"] = "播放一個簡短動作。"
L["EMOTE_GROUP_VOICE"] = "語音"
L["EMOTE_GROUP_VOICE_DESCRIPTION"] = "播放一句語音。"
L["EMOTE_GROUP_POSE"] = "姿態"
L["EMOTE_GROUP_POSE_DESCRIPTION"] = "持續到你移動為止。"
L["EMOTES_RESET_DESCRIPTION"] = "將清單恢復為預設表情。"
L["EMOTES_RESET_CONFIRM"] = "將表情清單重設為預設值？"

--------------------------------------------------------------------------------
-- Options: Ignored Buffs
--------------------------------------------------------------------------------

L["TAB_IGNORED_BUFFS"] = "忽略的增益"
L["IGNORED_BUFFS_DESCRIPTION"] =
	"此清單中的增益無論由誰施放，都不會發送感謝。你仍會收到文字提示和音效。"
L["IGNORED_BUFFS_ADD_RECENT"] = "忽略近期增益"
L["IGNORED_BUFFS_ADD_RECENT_DESCRIPTION"] =
	"新增你身上目前的一個增益，或你登入後其他玩家給你的一個增益。"
-- The first %s is the buff's icon and name, the second the player who cast it.
L["IGNORED_BUFFS_RECENT_FROM"] = "%s，來自 %s"
L["IGNORED_BUFFS_ADD"] = "新增增益"
L["IGNORED_BUFFS_ADD_DESCRIPTION"] =
	"輸入法術 ID，或按 Shift + 左鍵點擊增益連結將其放入輸入框，然後按 Enter 鍵。"
L["IGNORED_BUFFS_EMPTY"] = "尚未忽略任何增益。請在上方新增。"
L["IGNORED_BUFFS_REMOVE"] = "從清單中移除此增益。"
L["IGNORED_BUFFS_NOT_FOUND"] = "找不到與 %s 對應的增益。"
L["IGNORED_BUFFS_ALL_CHARACTERS"] = "所有角色"
L["IGNORED_BUFFS_PROMOTE_DESCRIPTION"] =
	"將此增益移到'所有角色'清單，這樣任何角色都不會為它發送感謝。"

--------------------------------------------------------------------------------
-- Options: Thank You Button
--------------------------------------------------------------------------------

L["TAB_THANK_YOU_BUTTON"] = "感謝按鈕"
L["BUTTON_DESCRIPTION"] = "一次按鍵即可對目標發送密語和表情。讓禮貌自動完成。"
-- One heading per button, numbered; %d is the button's position in the list.
L["BUTTON_SECTION"] = "感謝按鈕 %d"
L["BUTTON_EMOTE"] = "表情"
L["BUTTON_EMOTE_DESCRIPTION"] = "設定此按鈕對你的目標使用的表情，選擇'無'則不使用表情。"
L["BUTTON_EMOTE_NONE"] = "無"
-- Titles Thank You Button 1's emote checklist.
L["EMOTES_SELECT"] = "選擇表情"
L["BUTTON_ICON"] = "圖示"
L["BUTTON_ICON_DESCRIPTION"] = "設定此按鈕的巨集在巨集清單和快捷列上顯示的圖示。"
-- The Icon dropdown's first choice, the macros' own icon; every other choice is a picture alone.
L["BUTTON_ICON_DEFAULT"] = "預設"
--[[
    The toggle owns the macro in both directions, so the label is ENABLE rather
    than CREATE. Both strings carry the macro's name: with five buttons stacked,
    "which macro is this one?" should not need a hover.
]]
L["BUTTON_MACRO_ENABLE"] = '啟用巨集 "%s"'
L["BUTTON_MACRO_ENABLE_DESCRIPTION"] = "建立一個名為 %s 的巨集，關閉此項時會將其刪除。"
L["BUTTON_PICKUP"] = "拿起巨集"
L["BUTTON_PICKUP_DESCRIPTION"] = "將巨集 %s 放到滑鼠游標上，方便你拖到快捷列上。"
-- TRANSLATORS: keep {name} exactly as written; it is the token players type into the whisper.
L["BUTTON_WHISPER_DESCRIPTION"] =
	"設定此按鈕向你的目標發送的密語。{name} 會替換為對方的名字。留空則不發送密語。"
-- TRANSLATORS: %s is the token {name}, drawn in blue.
L["BUTTON_TOKENS"] = "預留位置：%s 你要感謝的人"

--------------------------------------------------------------------------------
-- Options: Drive-By Buffs
--------------------------------------------------------------------------------

L["TAB_RETURN_BUFF"] = "順手增益"
-- %s is the macro's name.
L["RETURN_BUFF_DESCRIPTION"] =
	"路過時順手為其他玩家施加增益。每當隊伍外的玩家為你施加增益時，%s 巨集就會以其為目標，按一下即可把你的增益回贈給對方。"
L["RETURN_BUFF_ENABLE"] = "啟用順手增益"
L["RETURN_BUFF_FEATURE_DESCRIPTION"] =
	"開啟順手增益巨集和視窗。巨集會對最後一個為你施加增益的隊伍外玩家施放你的增益，視窗會列出為你施加增益的玩家。關閉此選項時會刪除巨集並關閉視窗。"
-- %s is the macro's name.
L["RETURN_BUFF_MENU_SUMMARY"] =
	'按一下你的"%s"巨集，即可對最後一個為你施加增益的隊伍外玩家施放你的增益。'
-- %s is the player the macro casts on; %d their level.
L["RETURN_BUFF_MENU_AIMED"] = "已瞄準 %s。"
L["RETURN_BUFF_MENU_AIMED_LEVEL"] = "已瞄準 %s（%d級）。"
L["RETURN_BUFF_MENU_NOBODY"] = "最近沒有人為你施加增益，所以會對你目前的目標施放。"
-- The first %s is the player who buffed you, %d their level; the last %s is the buff the macro casts on them.
L["RETURN_BUFF_EXAMPLE"] = "最後為你施加增益的是%s，所以巨集會對其施放%s。"
L["RETURN_BUFF_EXAMPLE_LEVEL"] = "最後為你施加增益的是%s（%d級），所以巨集會對其施放%s。"
L["RETURN_BUFF_NONE"] = "這個角色還不會可以對其他玩家施放的增益。"
-- %d is the account's macro limit; %s the macro's name.
L["RETURN_BUFF_NO_MACRO_ROOM"] = '你的通用巨集已滿（%d個）。刪除一個，為"%s"騰出位置。'
L["RETURN_BUFF_HELP"] =
	"在有人為你施加增益之前，巨集會對你目前的目標施放。遊戲不允許插件在戰鬥中修改巨集，因此戰鬥中獲得的增益會在戰鬥結束後才更新巨集。"
L["RETURN_BUFF_RANK_HELP"] =
	"巨集會施放該玩家等級可接受的最高等級。如果 TFTB 無法看到其等級，則施放你的最高等級。"
-- The Drive-By Buffs window: its section on the panel, its switch and settings, and its own lines.
L["RETURN_FAVOR_WINDOW_HEADER"] = "順手增益視窗"
L["RETURN_FAVOR_WINDOW_ENABLE"] = "顯示順手增益視窗"
L["RETURN_FAVOR_WINDOW_ENABLE_DESCRIPTION"] =
	"列出你的目標和最近為你施加增益的陌生人，以及你可以給他們的增益。點擊圖示即可對其施放；右鍵點擊可將陌生人從清單中移除。"
L["RETURN_FAVOR_RESET_POSITION"] = "重設位置"
L["RETURN_FAVOR_RESET_POSITION_DESCRIPTION"] =
	'將"順手增益"和"取得 Good to Go"視窗放回它們最初出現的位置。'
L["RETURN_FAVOR_SECONDS"] = "清單保留時間"
L["RETURN_FAVOR_SECONDS_DESCRIPTION"] = "設定陌生人在最後一次為你施加增益後留在清單中的時長。"
L["RETURN_FAVOR_BUFFS"] = "提供的增益"
L["RETURN_FAVOR_BUFFS_DESCRIPTION"] =
	"設定巨集和視窗提供你的哪些增益。每位玩家只會得到適合其職業和等級的增益。每個角色都有自己的清單。"
L["RETURN_FAVOR_GOOD_TO_GO"] = "Good to Go 的增益值班正在列出這些玩家，因此此視窗保持隱藏。"
L["RETURN_FAVOR_CLOSED"] =
	"你關閉了此視窗。下次登入時，或將此選項關閉再開啟後，它會重新出現。"
-- The window's and the mini-map menu's row that puts the macro on the cursor for an action bar, and its switch.
L["RETURN_FAVOR_MACRO_ROW"] = '將"順手增益"放到你的快捷列上'
L["RETURN_FAVOR_MACRO_REMINDER"] = "顯示巨集提醒"
L["RETURN_FAVOR_MACRO_REMINDER_DESCRIPTION"] =
	"在視窗和小地圖選單中顯示一行，用於將巨集放到你的快捷列上，直到巨集已在快捷列上。"
L["RETURN_FAVOR_OPTIONS"] = "選項"
-- An icon's tooltip: CAST is its Click, %s who the cast lands on; TAKE_OFF is its Right-Click; CLICK is the gray hint beside CAST.
L["RETURN_FAVOR_TOOLTIP_CAST"] = "對 %s 施放"
L["RETURN_FAVOR_TOOLTIP_TAKE_OFF"] = "從清單中移除"
L["RETURN_FAVOR_CLICK"] = "點擊"
-- The mini-map menu's switch for the window, under Drive-By Buffs.
L["RETURN_FAVOR_MENU_WINDOW"] = "視窗"
-- The mini-map menu's last line under Drive-By Buffs, and the title of the window it opens.
L["GET_GOOD_TO_GO"] = "取得 Good to Go"
L["GET_GOOD_TO_GO_ABOUT"] = "順手增益是 Good to Go 中增益值班的輕量版。"
L["GET_GOOD_TO_GO_MORE"] =
	"想少花時間準備就能進團？Good to Go 會讓你的背包保持充足，發現缺少的增益，並讓你的消耗品和法術巨集保持最新。"
-- Sits right above the box holding Good to Go's CurseForge link.
L["GET_GOOD_TO_GO_LINK"] = "在 CurseForge 上取得完整插件。"
-- %s is the copy keys, Ctrl+C or Cmd+C.
L["GET_GOOD_TO_GO_COPY"] = "按 %s 複製連結。"

--------------------------------------------------------------------------------
-- Options: Wave to Friends
--------------------------------------------------------------------------------

L["TAB_WAVE_TO_FRIENDS"] = "好友問候"
L["WAVE_ENABLE"] = "啟用好友問候"
L["WAVE_ENABLE_DESCRIPTION"] = "滑鼠指向好友和公會成員時，對其使用表情。"
L["WAVE_DESCRIPTION"] = "在野外滑鼠指向好友和公會成員時，用表情向他們問候。"
L["WAVE_RULES"] = "不會對你的隊伍或團隊成員使用，戰鬥中、施法或釣魚時也不會使用。"
L["WAVE_RESTING_ENABLE"] = "僅在城鎮中"
L["WAVE_RESTING_ENABLE_DESCRIPTION"] = "僅在你於城鎮或旅店中休息時揮手。"
L["WAVE_COOLDOWN"] = "同一玩家冷卻時間"
L["WAVE_COOLDOWN_DESCRIPTION"] = "設定同一名玩家要隔多久才能再次被問候。"
-- %s is the default emotes' slash commands, as the client names them.
L["WAVE_EMOTES_RESET_DEFAULTS_DESCRIPTION"] = "將清單恢復為只勾選 %s。"

-- Custom List
L["WAVE_TAB_CUSTOM"] = "自訂清單"
L["WAVE_CUSTOM_DESCRIPTION"] =
	"這些玩家總是獲得專屬表情，優先於好友和公會。選擇'無'則永遠不對此人使用表情。"
-- One of these two follows WAVE_CUSTOM_DESCRIPTION: realm clients, then WoW Forever, which has no realms.
L["WAVE_CUSTOM_NAMES_REALM"] =
	"角色名稱-伺服器只符合該伺服器；只寫角色名稱則符合所有伺服器。"
L["WAVE_CUSTOM_NAMES_FOREVER"] =
	"完整姓名只符合一個角色；只寫名而不寫姓，則符合所有同名角色。"
L["WAVE_CUSTOM_ENABLE"] = "啟用自訂清單"
L["WAVE_CUSTOM_ENABLE_DESCRIPTION"] = "優先於好友和公會使用下方的名稱。"
L["WAVE_CUSTOM_OFF_WARNING"] = "自訂清單已關閉，因此下方的任何人都不會獲得其表情。"
L["WAVE_CUSTOM_ADD"] = "新增玩家"
L["WAVE_CUSTOM_ADD_DESCRIPTION"] =
	"輸入角色名稱或角色名稱-伺服器，然後按 Enter 鍵。多個名稱用逗號分隔。"
L["WAVE_CUSTOM_ADD_DESCRIPTION_FOREVER"] =
	"輸入完整姓名或只輸入名，然後按 Enter 鍵。多個名稱用逗號分隔。"
L["WAVE_CUSTOM_EMPTY"] = "尚無玩家。請在上方新增。"
L["WAVE_CUSTOM_EMOTE_DESCRIPTION"] = "設定對此玩家使用的表情，選擇'無'則永遠不對其使用表情。"
L["WAVE_CUSTOM_REMOVE"] = "從清單中移除此玩家。"

-- Friends
L["WAVE_TAB_FRIENDS"] = "好友"
L["WAVE_FRIENDS_ENABLE"] = "向好友揮手"
L["WAVE_FRIENDS_ENABLE_DESCRIPTION"] = "問候你好友名單中的角色。"
L["WAVE_BNET_ENABLE"] = "包含 Battle.net 好友"
L["WAVE_BNET_ENABLE_DESCRIPTION"] = "也問候你的 Battle.net 好友正在玩的角色。"
L["WAVE_FRIENDS_EMOTES_DESCRIPTION"] = "勾選對好友可用的表情，每次隨機選用一個。"

-- Guilds
L["WAVE_TAB_GUILDS"] = "公會"
L["WAVE_MY_GUILD_ENABLE"] = "向我的公會揮手"
L["WAVE_MY_GUILD_ENABLE_DESCRIPTION"] = "問候你所在公會的成員。"
L["WAVE_GUILD_ADD"] = "新增公會"
L["WAVE_GUILD_ADD_DESCRIPTION"] =
	"輸入公會名稱，然後按 Enter 鍵。多個公會用逗號分隔。不區分大小寫。"
L["WAVE_GUILDS_EMPTY"] = "尚無其他公會。請在上方新增。"
L["WAVE_GUILD_REMOVE"] = "從清單中移除此公會。"
L["WAVE_GUILDS_EMOTES_DESCRIPTION"] = "勾選對公會成員可用的表情，每次隨機選用一個。"

--------------------------------------------------------------------------------
-- Options: Whisper Message Row
--------------------------------------------------------------------------------

-- The caption beside every whisper box, on Give Thanks, Good News and each Thank You Button; Give Thanks has several boxes, so its caption is plural.
L["WHISPER_MESSAGE"] = "密語訊息"
L["WHISPER_MESSAGES"] = "密語訊息"
L["WHISPER_RANDOM"] = "隨機選用其中一則；空白框會被略過。"
-- Every Reset row's button, a whisper box's included.
L["OPTIONS_RESET"] = "重設"
L["WHISPER_MESSAGE_RESET_DESCRIPTION"] = "將密語訊息恢復為預設文字。"
-- Give Thanks' Reset, over its three message boxes.
L["WHISPER_MESSAGES_RESET_DESCRIPTION"] = "將第一則訊息恢復為預設文字，並清空另外兩則。"
L["WHISPER_MESSAGES_RESET_CONFIRM"] =
	"重設全部三則訊息？第一則將恢復為預設文字，另外兩則將被清空。"

-- The whisper composer around every editable whisper's box, on Give Thanks and Good News.
L["SEND_MESSAGES_IN"] = "訊息語言"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"設定 TFTB 向其他玩家發送訊息時使用的語言。切換語言時，若你沒有自己寫過，會換成該語言的預設文字。"
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"TFTB 發送的每則訊息都會帶上它，讓其他玩家知道這是插件發送的。"
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["WHISPER_TOKENS"] = "預留位置：%s 增益，%s 施法者"
L["WHISPER_TOO_LONG"] = "太長了，因此會改為發送預設文字。"
L["WHISPER_TEST"] = "發送測試給我"
L["WHISPER_TEST_DESCRIPTION"] = "把範例密語發給你自己，讓你看到和其他玩家完全一樣的效果。"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

-- The words every feature's state and every switch show.
L["MENU_ON"] = "開啟"
L["MENU_OFF"] = "關閉"
-- The Drive-By Buffs Window row while its close button has the window hidden.
L["MENU_CLOSED"] = "視窗已關"
L["MENU_TOGGLE"] = "切換"

-- %d is how many more buffs the list leaves out.
L["MENU_MORE"] = "還有 %d 個"

-- The button click that does what a menu row does, gray at the row's right.
L["MENU_CLICK_RIGHT"] = "右鍵點擊"

-- The menu's Options row.
L["MENU_OPTIONS"] = "TFTB 選項"

-- Give Thanks: the switches, named without their Enable.
L["MENU_PRAISE_DELAY"] = "感謝延遲"
L["MENU_WHISPER"] = "致謝密語"
L["MENU_PRINT"] = "文字提示"
L["MENU_SOUND"] = "音效"
-- The heading over the Dispels & Cures switch: what else Give Thanks gives thanks for.
L["MENU_ALSO_THANKS"] = "同時感謝"

-- %d is how many emotes the Emotes List has checked.
L["MENU_CHECKED"] = "已勾選 %d 個"
L["MENU_CHOOSE_EMOTES"] = "選擇表情"
L["MENU_RECENT"] = "最近的增益"
L["MENU_RECENT_HELP"] = "點擊即可在此角色上忽略此增益。"
L["MENU_RECENT_EMPTY"] = "還沒有來自其他玩家的增益。"
L["MENU_IGNORED_HELP"] = "點擊即可取消忽略此增益。"
L["MENU_IGNORED_EMPTY"] = "還沒有忽略的增益。"

-- %s is the buff's link.
L["MENU_IGNORED_PRINT"] = "已將 %s 加入忽略的增益。"
L["MENU_UNIGNORED_PRINT"] = "已將 %s 移出忽略的增益。"

-- Wave to Friends.
L["MENU_WAVE_WHEN"] = "何時揮手"
L["MENU_WHO_WAVES"] = "向誰揮手"
L["MENU_EDIT_CUSTOM"] = "編輯自訂清單"

--------------------------------------------------------------------------------
-- Defaults
--------------------------------------------------------------------------------

-- The Thank You Button whisper's default, in the client's own language; Give Thanks' and Good News' defaults live in Data/Message-Languages.lua.
L["DEFAULT_WHISPER"] = "謝謝，你最棒了！(="
