local L = LibStub("AceLocale-3.0"):NewLocale("TFTB", "ruRU")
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
	"Версия %s. Настройки (включая возможность отключить это сообщение) находятся в меню Настройки > Модификации > Thanks for the Buff (TFTB). Нравится этот аддон? Расскажите о нем другу, добавьте его в избранное на CurseForge или поставьте звезду на GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] =
	"В целях безопасности окно настроек нельзя открыть во время боя."

-- Buff print out: the player's name, then the buff they cast on you.
L["MESSAGE_BUFFED"] = "%s накладывает на вас %s!"
-- %s is the Drive-By Buffs macro's name.
L["MESSAGE_BUFFED_RETURN"] = 'Нажмите макрос "%s", чтобы наложить бафф в ответ.'
-- Dispels & Cures print out: the player's name, then the spell they cleared your debuff with.
L["MESSAGE_CURED"] = "%s снимает с вас дебафф заклинанием %s!"

-- Thank You Button
L["MESSAGE_SELECT_PLAYER"] = "Сначала выберите игрока в качестве цели."
L["MESSAGE_CANT_THANK_SELF"] = "Вы не можете благодарить себя!"

--------------------------------------------------------------------------------
-- Text Fragments
--------------------------------------------------------------------------------

L["UNKNOWN_SPELL"] = "Неизвестное заклинание"
L["SAMPLE_EXAMPLE"] = "Пример"
-- The cooldown choice shared by Give Thanks and Wave to Friends.
L["ONCE_PER_SESSION"] = "Раз за сеанс"

--------------------------------------------------------------------------------
-- Options: Main Panel
--------------------------------------------------------------------------------

L["OPTIONS_WELCOME_TOGGLE"] = "Включить приветственное сообщение"
L["OPTIONS_WELCOME_DESCRIPTION"] =
	"Выводит сообщение, которое видите только вы, при входе в игру."
L["OPTIONS_ENABLE_MINIMAP"] = "Включить кнопку у миникарты"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] =
	"Показывает кнопку TFTB у миникарты. При наведении курсора открывается меню со всеми функциями кнопки."
L["OPTIONS_DESCRIPTION"] =
	"Автоматически благодарите эмоцией или шепотом игроков, которые накладывают на вас баффы, возвращайте им бафф одним нажатием, сообщайте игрокам, что вы только что на них применили, приветствуйте друзей и согильдийцев взмахом руки и благодарите любого, кто у вас в цели, одним щелчком."
L["OPTIONS_FEATURES_HEADER"] = "Функции"
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/tftb"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Открывает окно настроек этого аддона."

-- Looking for Other Features?
L["OPTIONS_GOOD_TO_GO_HEADER"] = "Ищете другие функции?"
L["OPTIONS_GOOD_TO_GO_DESCRIPTION"] =
	"Некоторые функции переехали в наш новый аддон Good to Go. Его можно найти на CurseForge или Wago."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Помогите Thanks for the Buff (TFTB) повысить уровень"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Этот аддон создали игроки, которые любят эту игру и хотят сделать ее как можно интереснее для всех. Мы никогда не попросим пожертвований. Настоящее удовлетворение нам приносит знание того, что наша работа делает игру для вас немного лучше. Если это так, мы будем рады об этом услышать!"
L["OPTIONS_LEVEL_UP_WAYS"] =
	"Вот несколько способов помочь нам охватить больше игроков."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Поделитесь отзывом: нашли ошибку или есть идея? Сообщите нам в Discord. Ваши отзывы помогают нам улучшать аддон, а пул-реквесты всегда приветствуются."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Расскажите другу: знаете кого-то, кому может понравиться этот аддон? Расскажите ему о нем. Сарафанное радио помогает большему числу игроков находить отличные аддоны."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Добавьте в избранное на CurseForge: откройте ссылку на CurseForge ниже, войдите в аккаунт и нажмите на звездочку под кнопкой Download. Избранное помогает большему числу игроков находить аддон."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Поставьте звезду на GitHub: откройте ссылку на GitHub ниже, войдите в аккаунт и нажмите Star в правом верхнем углу. Звезды помогают проекту получить доступ к большему числу бесплатных инструментов для разработчиков."
L["OPTIONS_LEVEL_UP_THANKS"] = "Спасибо, что выбрали Thanks for the Buff (TFTB)!"

L["OPTIONS_FEEDBACK"] = "Отзывы и поддержка"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Ссылки для отзывов и поддержки"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] =
	"Чтобы скопировать ссылку, щелкните по ее полю, затем нажмите Ctrl+A и Ctrl+C."
L["OPTIONS_VERSION"] = "Версия %s"

--------------------------------------------------------------------------------
-- Options: Give Thanks
--------------------------------------------------------------------------------

L["TAB_GIVE_THANKS"] = "Благодарности"
L["GIVE_THANKS_ENABLE"] = "Включить благодарности"
L["GIVE_THANKS_ENABLE_DESCRIPTION"] =
	"Включает благодарности за баффы от игроков вне вашей группы."
L["GIVE_THANKS_DESCRIPTION"] =
	"Благодарите игроков вне вашей группы, когда они накладывают на вас баффы в открытом мире."
-- Shown on the Emotes List and Ignored Buffs pages while Give Thanks is off.
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GIVE_THANKS_LIST_PAUSED"] =
	'Функция "%s" выключена, поэтому этот список не используется. Ее переключатель находится на странице "%s".'

-- Thanks Limits
L["PRAISE_HEADER"] = "Ограничения благодарностей"
L["PRAISE_DESCRIPTION"] =
	"Эти настройки сдерживают и эмоцию, и шепот, чтобы волна баффов никогда не превратилась в спам."
-- The dropdown values carry the unit, so these labels do not repeat it.
L["GIVE_THANKS_OVERALL_COOLDOWN"] = "Задержка между благодарностями"
L["GIVE_THANKS_OVERALL_COOLDOWN_DESCRIPTION"] =
	'Задает задержку между одним раундом благодарностей и следующим, кто бы ни наложил на вас бафф. Выберите "Выкл.", чтобы благодарить за каждый бафф.'
L["GIVE_THANKS_SOURCE_COOLDOWN"] = "Задержка для того же игрока"
L["GIVE_THANKS_SOURCE_COOLDOWN_DESCRIPTION"] =
	'Задает задержку между благодарностями одному и тому же игроку. Выберите "Выкл.", чтобы благодарить за каждый бафф.'
L["GIVE_THANKS_MIN_DURATION"] = "Минимальная длительность баффа"
L["GIVE_THANKS_MIN_DURATION_DESCRIPTION"] =
	'Игнорирует баффы короче этого значения. Выберите "Выкл.", чтобы реагировать на каждый бафф.'
L["PRAISE_DELAY_ENABLE"] = "Включить задержку благодарности"
L["PRAISE_DELAY_DESCRIPTION"] =
	"Ненадолго откладывает шепот и эмоцию, чтобы благодарность не пришла в тот же миг, что и бафф. На уведомления это не влияет."
L["PRAISE_DELAY_LENGTH_DESCRIPTION"] =
	"Задает время ожидания перед отправкой шепота и эмоции."

-- Emotes
L["GIVE_THANKS_EMOTES_DESCRIPTION"] =
	"Функция Благодарности использует одну из отмеченных эмоций наугад."

-- Dispels & Cures
L["DISPELS_HEADER"] = "Рассеивание и исцеление"
L["DISPELS_DESCRIPTION"] =
	"Благодарите игроков вне вашей группы, когда они снимают с вас дебафф, так же как за бафф."
-- Follows DISPELS_DESCRIPTION on the one client where it only works out of combat.
L["DISPELS_OUT_OF_COMBAT"] = "Работает только вне боя."
L["DISPELS_ENABLE"] = "Включить рассеивание и исцеление"
L["DISPELS_ENABLE_DESCRIPTION"] =
	"Благодарит игрока вне вашей группы, который рассеивает или исцеляет дебафф на вас."

-- Give Thanks Whisper
L["GIVE_THANKS_WHISPER_HEADER"] = "Шепот благодарности"
L["GIVE_THANKS_WHISPER_ENABLE"] = "Включить шепот благодарности"
L["PRAISE_WHISPER_DESCRIPTION"] =
	"Шепчет благодарность игроку, который дал вам бафф."
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["PRAISE_WHISPER_MESSAGE_DESCRIPTION"] =
	"Задает, что TFTB шепчет игроку, который дал вам бафф. {spell} заменяется на бафф, а {name} на имя игрока. Оставьте поле пустым, чтобы ничего не шептать."

-- Notifications
L["NOTIFICATIONS_HEADER"] = "Уведомления"
L["NOTIFICATIONS_DESCRIPTION"] =
	"То, что получаете только вы. Текстовое сообщение, звук или и то, и другое."
L["NOTIFICATIONS_PRINT_ENABLE"] = "Включить текстовые сообщения"
L["NOTIFICATIONS_PRINT_DESCRIPTION"] =
	"Выводит сообщение, которое видите только вы, при получении баффа."
L["NOTIFICATIONS_SOUND_ENABLE"] = "Включить звуковые эффекты"
L["NOTIFICATIONS_SOUND_DESCRIPTION"] =
	"Воспроизводит звук при получении баффа. Слышите его только вы."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] =
	"Проиграть этот звук сейчас, включен звук или нет."

--------------------------------------------------------------------------------
-- Options: Good News
--------------------------------------------------------------------------------

L["TAB_GOOD_NEWS"] = "Хорошие новости"
L["GOOD_NEWS_ENABLE"] = "Включить хорошие новости"
L["GOOD_NEWS_ENABLE_DESCRIPTION"] =
	"Включает шепот, сообщающий игрокам, что вы только что на них применили."
L["GOOD_NEWS_DESCRIPTION"] =
	"Сообщайте игрокам, что вы только что на них применили, а для коротких баффов и сколько это длится, чтобы они использовали это по максимуму."
L["GOOD_NEWS_SCOPE"] = "Кто получает"
L["GOOD_NEWS_SCOPE_DESCRIPTION"] =
	"Задает, кто получает шепот функции Хорошие новости. Любой, на кого вы применили отслеживаемую способность, или только ваша группа или рейд."
L["GOOD_NEWS_SCOPE_ALWAYS"] = "Любой"
L["GOOD_NEWS_SCOPE_GROUP"] = "Только участники группы"
L["GOOD_NEWS_WHISPER_HEADER"] = "Шепот хороших новостей"
L["GOOD_NEWS_WHISPER_DESCRIPTION"] =
	"Что получает игрок, на которого вы применяете способность. Шепот отправляют только способности, отмеченные в разделе Отслеживаемые способности."
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["GOOD_NEWS_MESSAGE_DESCRIPTION"] =
	"Задает, что TFTB шепчет игроку, на которого вы применяете способность. {spell} заменяется на то, что вы применили, вместе с длительностью, если она меньше минуты, а {name} на имя игрока. Оставьте поле пустым, чтобы ничего не шептать."
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["GOOD_NEWS_TOKENS"] = "Подстановки: %s что вы применили, %s кто это получил"

-- Tracked Abilities
L["TAB_GOOD_NEWS_ABILITIES"] = "Отслеживаемые способности"
L["GOOD_NEWS_ABILITIES_DESCRIPTION"] =
	"Функция Хорошие новости шепчет о способностях, отмеченных здесь, когда вы применяете их на другого игрока."
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GOOD_NEWS_ABILITIES_PAUSED"] =
	'Функция "%s" выключена, поэтому пока ничего не отправляется шепотом. Ее переключатель находится на странице "%s".'
-- The heading over the rows no class owns: scrolls, and abilities cast by a trinket's pet.
L["GOOD_NEWS_ITEMS"] = "Предметы"

--------------------------------------------------------------------------------
-- Options: Emotes List
--------------------------------------------------------------------------------

L["TAB_EMOTES_LIST"] = "Список эмоций"
L["EMOTES_GRID_DESCRIPTION"] =
	"Отметьте эмоции, из которых функция Благодарности может выбирать, когда игрок вне вашей группы дает вам бафф; она использует одну наугад. Эмоции откладываются, пока вы в бою, произносите заклинание или рыбачите."

--[[
    The emote checklist, shared by this panel and Wave to Friends' Friends and
    Guilds tabs. Its group keys are EMOTE_GROUP_ plus each Data.EMOTE_GROUPS
    entry, upper-cased.
]]
L["EMOTE_GROUP_COUNT"] = "%s (отмечено %d из %d)"
L["EMOTE_GROUP_TEXT"] = "Текст"
L["EMOTE_GROUP_TEXT_DESCRIPTION"] = "Показывает только строку эмоции."
L["EMOTE_GROUP_GESTURE"] = "Жест"
L["EMOTE_GROUP_GESTURE_DESCRIPTION"] = "Проигрывает короткую анимацию."
L["EMOTE_GROUP_VOICE"] = "Голос"
L["EMOTE_GROUP_VOICE_DESCRIPTION"] = "Проигрывает голосовую реплику."
L["EMOTE_GROUP_POSE"] = "Поза"
L["EMOTE_GROUP_POSE_DESCRIPTION"] = "Держится, пока вы не двинетесь."
L["EMOTES_RESET_DESCRIPTION"] = "Возвращает в списке эмоции по умолчанию."
L["EMOTES_RESET_CONFIRM"] = "Сбросить список эмоций к значениям по умолчанию?"

--------------------------------------------------------------------------------
-- Options: Ignored Buffs
--------------------------------------------------------------------------------

L["TAB_IGNORED_BUFFS"] = "Игнорируемые баффы"
L["IGNORED_BUFFS_DESCRIPTION"] =
	"За баффы из этого списка благодарность не отправляется, кто бы их ни наложил. Текстовое сообщение и звук вы по-прежнему получаете."
L["IGNORED_BUFFS_ADD_RECENT"] = "Игнорировать недавний бафф"
L["IGNORED_BUFFS_ADD_RECENT_DESCRIPTION"] =
	"Добавляет бафф, который сейчас на вас, или тот, что другой игрок дал вам с момента входа в игру."
-- The first %s is the buff's icon and name, the second the player who cast it.
L["IGNORED_BUFFS_RECENT_FROM"] = "%s, от %s"
L["IGNORED_BUFFS_ADD"] = "Добавить бафф"
L["IGNORED_BUFFS_ADD_DESCRIPTION"] =
	"Введите ID заклинания или вставьте в поле ссылку на бафф с помощью Shift + левый клик, затем нажмите Enter."
L["IGNORED_BUFFS_EMPTY"] = "Игнорируемых баффов пока нет. Добавьте бафф выше."
L["IGNORED_BUFFS_REMOVE"] = "Удаляет этот бафф из списка."
L["IGNORED_BUFFS_NOT_FOUND"] = "Бафф для %s не найден."
L["IGNORED_BUFFS_ALL_CHARACTERS"] = "Все персонажи"
L["IGNORED_BUFFS_PROMOTE_DESCRIPTION"] =
	'Переносит этот бафф в список "Все персонажи", чтобы за него не благодарили ни на одном персонаже.'

--------------------------------------------------------------------------------
-- Options: Thank You Button
--------------------------------------------------------------------------------

L["TAB_THANK_YOU_BUTTON"] = "Кнопка благодарности"
L["BUTTON_DESCRIPTION"] =
	"Отправляйте цели шепот и эмоцию одним нажатием. Вежливость на автомате."
-- One heading per button, numbered; %d is the button's position in the list.
L["BUTTON_SECTION"] = "Кнопка благодарности %d"
L["BUTTON_EMOTE"] = "Эмоция"
L["BUTTON_EMOTE_DESCRIPTION"] =
	"Задает эмоцию, которую эта кнопка адресует вашей цели. Вариант Нет отключает эмоцию."
L["BUTTON_EMOTE_NONE"] = "Нет"
-- Titles Thank You Button 1's emote checklist.
L["EMOTES_SELECT"] = "Выбрать эмоции"
L["BUTTON_ICON"] = "Значок"
L["BUTTON_ICON_DESCRIPTION"] =
	"Задает значок, который макрос этой кнопки показывает в списке макросов и на панелях команд."
-- The Icon dropdown's first choice, the macros' own icon; every other choice is a picture alone.
L["BUTTON_ICON_DEFAULT"] = "По умолчанию"
--[[
    The toggle owns the macro in both directions, so the label is ENABLE rather
    than CREATE. Both strings carry the macro's name: with five buttons stacked,
    "which macro is this one?" should not need a hover.
]]
L["BUTTON_MACRO_ENABLE"] = 'Включить макрос "%s"'
L["BUTTON_MACRO_ENABLE_DESCRIPTION"] =
	"Создает макрос с именем %s и снова удаляет его, когда вы отключаете этот параметр."
L["BUTTON_PICKUP"] = "Взять макрос"
L["BUTTON_PICKUP_DESCRIPTION"] =
	"Берет макрос %s на курсор, чтобы вы могли положить его на панель команд."
-- TRANSLATORS: keep {name} exactly as written; it is the token players type into the whisper.
L["BUTTON_WHISPER_DESCRIPTION"] =
	"Задает, что эта кнопка шепчет вашей цели. {name} заменяется ее именем. Оставьте поле пустым, чтобы ничего не шептать."
-- TRANSLATORS: %s is the token {name}, drawn in blue.
L["BUTTON_TOKENS"] = "Подстановки: %s кого вы благодарите"

--------------------------------------------------------------------------------
-- Options: Drive-By Buffs
--------------------------------------------------------------------------------

L["TAB_RETURN_BUFF"] = "Баффы мимоходом"
-- %s is the macro's name.
L["RETURN_BUFF_DESCRIPTION"] =
	"Накладывайте баффы на игроков мимоходом. Каждый раз, когда игрок не из вашей группы накладывает на вас бафф, макрос %s нацеливается на него, и одно нажатие возвращает ему ваш бафф."
L["RETURN_BUFF_ENABLE"] = 'Включить "Баффы мимоходом"'
L["RETURN_BUFF_FEATURE_DESCRIPTION"] =
	'Включает макрос и окно "Баффы мимоходом". Макрос накладывает ваш бафф на последнего игрока не из вашей группы, наложившего бафф на вас, а окно показывает таких игроков. При выключении этой настройки макрос удаляется, а окно закрывается.'
-- %s is the macro's name.
L["RETURN_BUFF_MENU_SUMMARY"] =
	'Одно нажатие макроса "%s" накладывает ваш бафф на последнего игрока не из вашей группы, наложившего бафф на вас.'
-- %s is the player the macro casts on; %d their level.
L["RETURN_BUFF_MENU_AIMED"] = "Нацелен на %s."
L["RETURN_BUFF_MENU_AIMED_LEVEL"] = "Нацелен на %s (уровень %d)."
L["RETURN_BUFF_MENU_NOBODY"] =
	"В последнее время никто не накладывал на вас бафф, поэтому макрос применяется к вашей цели."
-- The first %s is the player who buffed you, %d their level; the last %s is the buff the macro casts on them.
L["RETURN_BUFF_EXAMPLE"] =
	"Последним вас баффнул %s, поэтому макрос наложит на него %s."
L["RETURN_BUFF_EXAMPLE_LEVEL"] =
	"Последним вас баффнул %s (уровень %d), поэтому макрос наложит на него %s."
L["RETURN_BUFF_NONE"] =
	"Этот персонаж пока не знает баффов, которые можно наложить на других игроков."
-- %d is the account's macro limit; %s the macro's name.
L["RETURN_BUFF_NO_MACRO_ROOM"] =
	'Общие макросы учетной записи заполнены (%d). Удалите один, чтобы освободить место для "%s".'
L["RETURN_BUFF_HELP"] =
	"Пока никто не наложил на вас бафф, макрос применяется к вашей цели. Игра не дает аддонам менять макросы в бою, поэтому бафф, полученный посреди боя, перенацелит макрос после окончания боя."
L["RETURN_BUFF_RANK_HELP"] =
	"Макрос применяет наивысший ранг, доступный для уровня этого игрока. Если TFTB не увидел его уровень, применяется ваш наивысший ранг."
-- The Drive-By Buffs window: its section on the panel, its switch and settings, and its own lines.
L["RETURN_FAVOR_WINDOW_HEADER"] = 'Окно "Баффы мимоходом"'
L["RETURN_FAVOR_WINDOW_ENABLE"] = 'Показывать окно "Баффы мимоходом"'
L["RETURN_FAVOR_WINDOW_ENABLE_DESCRIPTION"] =
	"Показывает вашу цель и незнакомцев, которые недавно наложили на вас бафф, и баффы, которые вы можете им дать. Щелкните значок, чтобы применить его к ним; щелкните правой кнопкой, чтобы убрать незнакомца из списка."
L["RETURN_FAVOR_RESET_POSITION"] = "Сбросить положение"
L["RETURN_FAVOR_RESET_POSITION_DESCRIPTION"] =
	'Возвращает окна "Баффы мимоходом" и "Установить Good to Go" туда, где они появляются изначально.'
L["RETURN_FAVOR_SECONDS"] = "Сколько держать в списке"
L["RETURN_FAVOR_SECONDS_DESCRIPTION"] =
	"Задает, как долго незнакомец остается в списке после своего последнего баффа."
L["RETURN_FAVOR_BUFFS"] = "Предлагаемые баффы"
L["RETURN_FAVOR_BUFFS_DESCRIPTION"] =
	"Задает, какие из ваших баффов предлагают макрос и окно. Каждый игрок получает только те, что подходят его классу и уровню. У каждого персонажа свой список."
L["RETURN_FAVOR_GOOD_TO_GO"] =
	'"Дежурство по баффам" из Good to Go показывает этих игроков, поэтому это окно скрыто.'
L["RETURN_FAVOR_CLOSED"] =
	"Вы закрыли окно. Оно вернется при следующем входе в игру или когда вы выключите и снова включите этот параметр."
-- The window's and the mini-map menu's row that puts the macro on the cursor for an action bar, and its switch.
L["RETURN_FAVOR_MACRO_ROW"] = 'Разместить "Баффы мимоходом" на панелях'
L["RETURN_FAVOR_MACRO_REMINDER"] = "Показывать напоминание о макросе"
L["RETURN_FAVOR_MACRO_REMINDER_DESCRIPTION"] =
	"Показывает в окне и в меню у миникарты строку, которая помогает разместить макрос на панелях команд, пока его там нет."
L["RETURN_FAVOR_OPTIONS"] = "Настройки"
-- An icon's tooltip: CAST is its Click, %s who the cast lands on; TAKE_OFF is its Right-Click; CLICK is the gray hint beside CAST.
L["RETURN_FAVOR_TOOLTIP_CAST"] = "Применить к игроку %s"
L["RETURN_FAVOR_TOOLTIP_TAKE_OFF"] = "Убрать из списка"
L["RETURN_FAVOR_CLICK"] = "Клик"
-- The mini-map menu's switch for the window, under Drive-By Buffs.
L["RETURN_FAVOR_MENU_WINDOW"] = "Окно"
-- The mini-map menu's last line under Drive-By Buffs, and the title of the window it opens.
L["GET_GOOD_TO_GO"] = "Установить Good to Go"
L["GET_GOOD_TO_GO_ABOUT"] =
	'Функция "Баффы мимоходом" является облегченной версией "Дежурства по баффам" из Good to Go.'
L["GET_GOOD_TO_GO_MORE"] =
	"Хотите быть готовы к рейду с меньшей подготовкой? Good to Go пополняет ваши сумки, замечает недостающие баффы и поддерживает в актуальном состоянии макросы расходников и заклинаний."
-- Sits right above the box holding Good to Go's CurseForge link.
L["GET_GOOD_TO_GO_LINK"] = "Скачайте полную версию аддона на CurseForge."
-- %s is the copy keys, Ctrl+C or Cmd+C.
L["GET_GOOD_TO_GO_COPY"] = "Нажмите %s, чтобы скопировать ссылку."

--------------------------------------------------------------------------------
-- Options: Wave to Friends
--------------------------------------------------------------------------------

L["TAB_WAVE_TO_FRIENDS"] = "Приветствие друзей"
L["WAVE_ENABLE"] = "Включить приветствие друзей"
L["WAVE_ENABLE_DESCRIPTION"] =
	"Включает эмоцию для друзей и согильдийцев, когда вы наводите на них курсор."
L["WAVE_DESCRIPTION"] =
	"Приветствуйте друзей и согильдийцев эмоцией, когда наводите на них курсор в открытом мире."
L["WAVE_RULES"] =
	"Никогда для вашей группы или рейда и никогда, пока вы в бою, произносите заклинание или рыбачите."
L["WAVE_RESTING_ENABLE"] = "Только в городе"
L["WAVE_RESTING_ENABLE_DESCRIPTION"] =
	"Приветствует только во время отдыха, в городе или таверне."
L["WAVE_COOLDOWN"] = "Задержка для того же игрока"
L["WAVE_COOLDOWN_DESCRIPTION"] =
	"Задает, через какое время того же игрока можно поприветствовать снова."
-- %s is the default emotes' slash commands, as the client names them.
L["WAVE_EMOTES_RESET_DEFAULTS_DESCRIPTION"] =
	"Оставляет в списке отмеченными только %s."

-- Custom List
L["WAVE_TAB_CUSTOM"] = "Свой список"
L["WAVE_CUSTOM_DESCRIPTION"] =
	"Игроки, которые всегда получают свою эмоцию, даже раньше вкладок Друзья и Гильдии. Выберите Нет, чтобы никогда не адресовать кому-то эмоцию."
-- One of these two follows WAVE_CUSTOM_DESCRIPTION: realm clients, then WoW Forever, which has no realms.
L["WAVE_CUSTOM_NAMES_REALM"] =
	"Имя-Сервер подходит только для этого сервера; имя без сервера подходит для любого сервера."
L["WAVE_CUSTOM_NAMES_FOREVER"] =
	"Полное имя подходит одному персонажу; одно имя без фамилии подходит всем, у кого оно такое же."
L["WAVE_CUSTOM_ENABLE"] = "Включить свой список"
L["WAVE_CUSTOM_ENABLE_DESCRIPTION"] =
	"Использует имена ниже раньше вкладок Друзья и Гильдии."
L["WAVE_CUSTOM_OFF_WARNING"] =
	"Свой список выключен, поэтому никто ниже не получит свою эмоцию."
L["WAVE_CUSTOM_ADD"] = "Добавить игрока"
L["WAVE_CUSTOM_ADD_DESCRIPTION"] =
	"Введите имя или Имя-Сервер, затем нажмите Enter. Несколько имен разделяйте запятыми."
L["WAVE_CUSTOM_ADD_DESCRIPTION_FOREVER"] =
	"Введите полное имя или только имя без фамилии, затем нажмите Enter. Несколько имен разделяйте запятыми."
L["WAVE_CUSTOM_EMPTY"] = "Игроков пока нет. Добавьте игрока выше."
L["WAVE_CUSTOM_EMOTE_DESCRIPTION"] =
	"Задает эмоцию для этого игрока. Вариант Нет отключает для него эмоции."
L["WAVE_CUSTOM_REMOVE"] = "Удаляет этого игрока из списка."

-- Friends
L["WAVE_TAB_FRIENDS"] = "Друзья"
L["WAVE_FRIENDS_ENABLE"] = "Махать друзьям"
L["WAVE_FRIENDS_ENABLE_DESCRIPTION"] =
	"Приветствует персонажей из вашего списка друзей."
L["WAVE_BNET_ENABLE"] = "Включая друзей Battle.net"
L["WAVE_BNET_ENABLE_DESCRIPTION"] =
	"Также приветствует персонажей, за которых играют ваши друзья Battle.net."
L["WAVE_FRIENDS_EMOTES_DESCRIPTION"] =
	"Отметьте эмоции для друзей; используется одна наугад."

-- Guilds
L["WAVE_TAB_GUILDS"] = "Гильдии"
L["WAVE_MY_GUILD_ENABLE"] = "Махать своей гильдии"
L["WAVE_MY_GUILD_ENABLE_DESCRIPTION"] =
	"Приветствует членов гильдии, в которой вы состоите."
L["WAVE_GUILD_ADD"] = "Добавить гильдию"
L["WAVE_GUILD_ADD_DESCRIPTION"] =
	"Введите название гильдии, затем нажмите Enter. Несколько гильдий разделяйте запятыми. Регистр букв не важен."
L["WAVE_GUILDS_EMPTY"] = "Других гильдий пока нет. Добавьте гильдию выше."
L["WAVE_GUILD_REMOVE"] = "Удаляет эту гильдию из списка."
L["WAVE_GUILDS_EMOTES_DESCRIPTION"] =
	"Отметьте эмоции для согильдийцев; используется одна наугад."

--------------------------------------------------------------------------------
-- Options: Whisper Message Row
--------------------------------------------------------------------------------

-- The caption beside every whisper box, on Give Thanks, Good News and each Thank You Button; Give Thanks has several boxes, so its caption is plural.
L["WHISPER_MESSAGE"] = "Текст шепота"
L["WHISPER_MESSAGES"] = "Тексты шепота"
L["WHISPER_RANDOM"] =
	"Выбирается случайный текст; пустое поле пропускается."
-- Every Reset row's button, a whisper box's included.
L["OPTIONS_RESET"] = "Сбросить"
L["WHISPER_MESSAGE_RESET_DESCRIPTION"] = "Возвращает текст шепота к стандартному."
-- Give Thanks' Reset, over its three message boxes.
L["WHISPER_MESSAGES_RESET_DESCRIPTION"] =
	"Возвращает первый текст к стандартному и очищает два других."
L["WHISPER_MESSAGES_RESET_CONFIRM"] =
	"Сбросить все три текста? Первый вернется к стандартному, а два других будут очищены."

-- The whisper composer around every editable whisper's box, on Give Thanks and Good News.
L["SEND_MESSAGES_IN"] = "Язык сообщений"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"Задает язык, на котором TFTB пишет другим игрокам. При выборе другого языка подставляется его стандартный текст, если вы не написали свой."
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"Добавляется к каждому сообщению TFTB, чтобы другие игроки видели, что его отправил аддон."
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["WHISPER_TOKENS"] = "Подстановки: %s бафф, %s кто его дал"
L["WHISPER_TOO_LONG"] =
	"Слишком длинно, поэтому будет отправлен стандартный текст."
L["WHISPER_TEST"] = "Отправить тест себе"
L["WHISPER_TEST_DESCRIPTION"] =
	"Шепчет пример вам, чтобы вы увидели его так же, как другие игроки."

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

-- The words every feature's state and every switch show.
L["MENU_ON"] = "Вкл."
L["MENU_OFF"] = "Выкл."
-- The Drive-By Buffs Window row while its close button has the window hidden.
L["MENU_CLOSED"] = "Закрыто"
L["MENU_TOGGLE"] = "Переключить"

-- %d is how many more buffs the list leaves out.
L["MENU_MORE"] = "Еще %d"

-- The button click that does what a menu row does, gray at the row's right.
L["MENU_CLICK_RIGHT"] = "Правый клик"

-- The menu's Options row.
L["MENU_OPTIONS"] = "Настройки TFTB"

-- Give Thanks: the switches, named without their Enable.
L["MENU_PRAISE_DELAY"] = "Задержка благодарности"
L["MENU_WHISPER"] = "Шепот благодарности"
L["MENU_PRINT"] = "Текстовые сообщения"
L["MENU_SOUND"] = "Звуковые эффекты"
-- The heading over the Dispels & Cures switch: what else Give Thanks gives thanks for.
L["MENU_ALSO_THANKS"] = "Также благодарит за"

-- %d is how many emotes the Emotes List has checked.
L["MENU_CHECKED"] = "%d отмечено"
L["MENU_CHOOSE_EMOTES"] = "Выбрать эмоции"
L["MENU_RECENT"] = "Недавние баффы"
L["MENU_RECENT_HELP"] =
	"Нажмите, чтобы игнорировать этот бафф на этом персонаже."
L["MENU_RECENT_EMPTY"] = "Пока нет баффов от других игроков."
L["MENU_IGNORED_HELP"] = "Нажмите, чтобы перестать игнорировать этот бафф."
L["MENU_IGNORED_EMPTY"] = "Пока нет игнорируемых баффов."

-- %s is the buff's link.
L["MENU_IGNORED_PRINT"] = "%s теперь в списке игнорируемых баффов."
L["MENU_UNIGNORED_PRINT"] = "%s больше не в списке игнорируемых баффов."

-- Wave to Friends.
L["MENU_WAVE_WHEN"] = "Когда приветствовать"
L["MENU_WHO_WAVES"] = "Кого приветствовать"
L["MENU_EDIT_CUSTOM"] = "Изменить свой список"

--------------------------------------------------------------------------------
-- Defaults
--------------------------------------------------------------------------------

-- The Thank You Button whisper's default, in the client's own language; Give Thanks' and Good News' defaults live in Data/Message-Languages.lua.
L["DEFAULT_WHISPER"] = "Спасибо, ты супер! (="
