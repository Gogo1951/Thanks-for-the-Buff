local L = LibStub("AceLocale-3.0"):NewLocale("TFTB", "deDE")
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
	"Version %s. Einstellungen (einschließlich der Option, diese Nachricht zu deaktivieren) findet Ihr unter Optionen > AddOns > Thanks for the Buff (TFTB). Gefällt Euch dieses Add-on? Erzählt einem Freund davon, markiert es auf CurseForge als Favorit oder vergebt auf GitHub einen Star. (="
L["CHAT_OPTIONS_IN_COMBAT"] =
	"Aus Sicherheitsgründen kann das Optionsmenü während des Kampfes nicht geöffnet werden."

-- Buff print out: the player's name, then the buff they cast on you.
L["MESSAGE_BUFFED"] = "%s hat Euch mit %s gebufft!"
-- %s is the Drive-By Buffs macro's name.
L["MESSAGE_BUFFED_RETURN"] = 'Drückt Euer Makro "%s", um den Buff zu erwidern.'
-- Dispels & Cures print out: the player's name, then the spell they cleared your debuff with.
L["MESSAGE_CURED"] = "%s hat Euch mit %s gereinigt!"

-- Thank You Button
L["MESSAGE_SELECT_PLAYER"] = "Nehmt zuerst einen Spieler ins Ziel."
L["MESSAGE_CANT_THANK_SELF"] = "Ihr könnt Euch nicht selbst danken!"

--------------------------------------------------------------------------------
-- Text Fragments
--------------------------------------------------------------------------------

L["UNKNOWN_SPELL"] = "Unbekannter Zauber"
L["SAMPLE_EXAMPLE"] = "Beispiel"
-- The cooldown choice shared by Give Thanks and Wave to Friends.
L["ONCE_PER_SESSION"] = "Einmal pro Sitzung"

--------------------------------------------------------------------------------
-- Options: Main Panel
--------------------------------------------------------------------------------

L["OPTIONS_WELCOME_TOGGLE"] = "Willkommensnachricht aktivieren"
L["OPTIONS_WELCOME_DESCRIPTION"] = "Gibt beim Einloggen eine Nachricht aus, die nur Ihr seht."
L["OPTIONS_ENABLE_MINIMAP"] = "Minikarten-Schaltfläche aktivieren"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] =
	"Zeigt die TFTB-Schaltfläche an Eurer Minikarte. Wenn Ihr mit der Maus darüberfahrt, öffnet sich ein Menü mit allem, was die Schaltfläche kann."
L["OPTIONS_DESCRIPTION"] =
	"Bedankt Euch automatisch per Emote oder Flüstern bei Spielern, die Euch buffen, bufft sie mit einem Tastendruck zurück, sagt Spielern, was Ihr gerade auf sie gewirkt habt, grüßt Freunde und Gildenmitglieder mit einem Winken und dankt jedem, den Ihr anvisiert, mit einem Klick."
L["OPTIONS_FEATURES_HEADER"] = "Funktionen"
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/tftb"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Öffnet das Optionsmenü dieses Add-ons."

-- Looking for Other Features?
L["OPTIONS_GOOD_TO_GO_HEADER"] = "Sucht Ihr andere Funktionen?"
L["OPTIONS_GOOD_TO_GO_DESCRIPTION"] =
	"Einige Funktionen sind in unser neues Add-on Good to Go umgezogen. Ihr findet es auf CurseForge oder Wago."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Helft Thanks for the Buff (TFTB) beim Stufenaufstieg"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Dieses Add-on wurde von Spielern entwickelt, die dieses Spiel lieben und es für alle so unterhaltsam wie möglich machen wollen. Wir werden niemals um Spenden bitten. Die wahre Genugtuung liegt im Wissen, dass unsere Arbeit Euch das Spiel ein wenig besser macht. Wenn das so ist, würden wir gern davon hören!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Hier sind ein paar Möglichkeiten, wie Ihr uns helfen könnt, mehr Spieler zu erreichen."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Feedback geben: Einen Fehler gefunden oder eine Idee? Sagt es uns auf Discord. Euer Feedback hilft uns, das Add-on zu verbessern, und Pull Requests sind jederzeit willkommen."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Einem Freund erzählen: Kennt Ihr jemanden, dem dieses Add-on gefallen könnte? Erzählt ihm davon. Mundpropaganda hilft mehr Spielern, großartige Add-ons zu entdecken."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Auf CurseForge favorisieren: Öffnet unten den CurseForge-Link, meldet Euch an und klickt auf den Stern unter dem Download-Button. Favoriten helfen mehr Spielern, das Add-on zu entdecken."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Star auf GitHub: Öffnet unten den GitHub-Link, meldet Euch an und klickt oben rechts auf Star. Stars helfen dem Projekt, sich für weitere kostenlose Entwicklerwerkzeuge zu qualifizieren."
L["OPTIONS_LEVEL_UP_THANKS"] = "Danke, dass Ihr Euch für Thanks for the Buff (TFTB) entschieden habt!"

L["OPTIONS_FEEDBACK"] = "Feedback & Unterstützung"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Links für Feedback & Unterstützung"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Um einen Link zu kopieren, klickt in sein Feld und drückt dann Strg+A und Strg+C."
L["OPTIONS_VERSION"] = "Version %s"

--------------------------------------------------------------------------------
-- Options: Give Thanks
--------------------------------------------------------------------------------

L["TAB_GIVE_THANKS"] = "Danksagung"
L["GIVE_THANKS_ENABLE"] = "Danksagung aktivieren"
L["GIVE_THANKS_ENABLE_DESCRIPTION"] = "Aktiviert den Dank für Buffs von Spielern außerhalb Eurer Gruppe."
L["GIVE_THANKS_DESCRIPTION"] = "Dankt Spielern außerhalb Eurer Gruppe, wenn sie Euch in der offenen Welt buffen."
-- Shown on the Emotes List and Ignored Buffs pages while Give Thanks is off.
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GIVE_THANKS_LIST_PAUSED"] =
	"Die Funktion %s ist aus, daher wird diese Liste nicht genutzt. Ihr Schalter ist auf der Seite %s."

-- Thanks Limits
L["PRAISE_HEADER"] = "Dank-Grenzen"
L["PRAISE_DESCRIPTION"] =
	"Diese Einstellungen halten Emote und Flüstern gleichermaßen zurück, damit aus einer Welle von Buffs nie Spam wird."
-- The dropdown values carry the unit, so these labels do not repeat it.
L["GIVE_THANKS_OVERALL_COOLDOWN"] = "Dank-Abklingzeit"
L["GIVE_THANKS_OVERALL_COOLDOWN_DESCRIPTION"] =
	"Legt die Verzögerung zwischen einer Dankesrunde und der nächsten fest, ganz gleich, wer Euch gebufft hat. Auf Aus gestellt, wird für jeden Buff gedankt."
L["GIVE_THANKS_SOURCE_COOLDOWN"] = "Abklingzeit für denselben Spieler"
L["GIVE_THANKS_SOURCE_COOLDOWN_DESCRIPTION"] =
	"Legt die Verzögerung fest, bevor demselben Spieler erneut gedankt wird. Auf Aus gestellt, wird für jeden Buff gedankt."
L["GIVE_THANKS_MIN_DURATION"] = "Minimale Buff-Dauer"
L["GIVE_THANKS_MIN_DURATION_DESCRIPTION"] =
	"Ignoriert Buffs, die kürzer als dieser Wert sind. Auf Aus gestellt, wird auf jeden Buff reagiert."
L["PRAISE_DELAY_ENABLE"] = "Dank-Verzögerung aktivieren"
L["PRAISE_DELAY_DESCRIPTION"] =
	"Wartet einen Moment vor dem Flüstern und dem Emote, damit Euer Dank nicht im selben Augenblick wie der Buff eintrifft. Benachrichtigungen bleiben unberührt."
L["PRAISE_DELAY_LENGTH_DESCRIPTION"] = "Legt fest, wie lange gewartet wird, bevor Flüstern und Emote gesendet werden."

-- Emotes
L["GIVE_THANKS_EMOTES_DESCRIPTION"] = "Danksagung sendet zufällig eines Eurer angehakten Emotes."

-- Dispels & Cures
L["DISPELS_HEADER"] = "Bannen & Heilen"
L["DISPELS_DESCRIPTION"] =
	"Dankt Spielern außerhalb Eurer Gruppe, wenn sie einen Schwächungszauber von Euch entfernen, genau wie bei einem Buff."
-- Follows DISPELS_DESCRIPTION on the one client where it only works out of combat.
L["DISPELS_OUT_OF_COMBAT"] = "Funktioniert nur außerhalb des Kampfes."
L["DISPELS_ENABLE"] = "Bannen & Heilen aktivieren"
L["DISPELS_ENABLE_DESCRIPTION"] =
	"Dankt einem Spieler außerhalb Eurer Gruppe, der einen Schwächungszauber von Euch bannt oder heilt."

-- Give Thanks Whisper
L["GIVE_THANKS_WHISPER_HEADER"] = "Danksagungs-Flüstern"
L["GIVE_THANKS_WHISPER_ENABLE"] = "Danksagungs-Flüstern aktivieren"
L["PRAISE_WHISPER_DESCRIPTION"] = "Flüstert dem Spieler, der Euch gebufft hat, ein Dankeschön zu."
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["PRAISE_WHISPER_MESSAGE_DESCRIPTION"] =
	"Legt fest, was TFTB dem Spieler zuflüstert, der Euch gebufft hat. {spell} wird durch den Buff ersetzt, {name} durch seinen Namen. Bleibt das Feld leer, wird nichts geflüstert."

-- Notifications
L["NOTIFICATIONS_HEADER"] = "Benachrichtigungen"
L["NOTIFICATIONS_DESCRIPTION"] = "Was nur Ihr bekommt. Eine Textmeldung, ein Ton oder beides."
L["NOTIFICATIONS_PRINT_ENABLE"] = "Textmeldungen aktivieren"
L["NOTIFICATIONS_PRINT_DESCRIPTION"] = "Gibt eine Nachricht aus, die nur Ihr seht, wenn Ihr einen Buff erhaltet."
L["NOTIFICATIONS_SOUND_ENABLE"] = "Soundeffekte aktivieren"
L["NOTIFICATIONS_SOUND_DESCRIPTION"] = "Spielt einen Ton ab, wenn Ihr einen Buff erhaltet. Nur Ihr hört ihn."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Spielt diesen Sound jetzt ab, egal ob der Sound eingeschaltet ist oder nicht."

--------------------------------------------------------------------------------
-- Options: Good News
--------------------------------------------------------------------------------

L["TAB_GOOD_NEWS"] = "Gute Neuigkeiten"
L["GOOD_NEWS_ENABLE"] = "Gute Neuigkeiten aktivieren"
L["GOOD_NEWS_ENABLE_DESCRIPTION"] = "Aktiviert ein Flüstern, das Spielern sagt, was Ihr gerade auf sie gewirkt habt."
L["GOOD_NEWS_DESCRIPTION"] =
	"Lasst Spieler wissen, was Ihr gerade auf sie gewirkt habt und bei kurzen Buffs, wie lange es anhält, damit sie das Beste daraus machen können."
L["GOOD_NEWS_SCOPE"] = "Wer es bekommt"
L["GOOD_NEWS_SCOPE_DESCRIPTION"] =
	"Legt fest, wer ein Flüstern von Gute Neuigkeiten bekommt. Jeder, auf den Ihr eine verfolgte Fähigkeit wirkt, oder nur Eure Gruppe oder Euer Schlachtzug."
L["GOOD_NEWS_SCOPE_ALWAYS"] = "Jeder"
L["GOOD_NEWS_SCOPE_GROUP"] = "Nur Gruppenmitglieder"
L["GOOD_NEWS_WHISPER_HEADER"] = "Flüstern für Gute Neuigkeiten"
L["GOOD_NEWS_WHISPER_DESCRIPTION"] =
	"Was der Spieler erhält, auf den Ihr wirkt. Nur die unter Verfolgte Fähigkeiten angehakten Fähigkeiten senden eines."
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["GOOD_NEWS_MESSAGE_DESCRIPTION"] =
	"Legt fest, was TFTB dem Spieler zuflüstert, auf den Ihr wirkt. {spell} wird durch das Gewirkte ersetzt, samt Dauer, wenn sie unter einer Minute liegt, {name} durch seinen Namen. Bleibt das Feld leer, wird nichts geflüstert."
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["GOOD_NEWS_TOKENS"] = "Platzhalter: %s was Ihr wirkt, %s wer es bekommen hat"

-- Tracked Abilities
L["TAB_GOOD_NEWS_ABILITIES"] = "Verfolgte Fähigkeiten"
L["GOOD_NEWS_ABILITIES_DESCRIPTION"] =
	"Gute Neuigkeiten flüstert über die hier angehakten Fähigkeiten, wenn Ihr sie auf einen anderen Spieler wirkt."
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GOOD_NEWS_ABILITIES_PAUSED"] =
	"Die Funktion %s ist aus, daher wird noch nichts geflüstert. Ihr Schalter ist auf der Seite %s."
-- The heading over the rows no class owns: scrolls, and abilities cast by a trinket's pet.
L["GOOD_NEWS_ITEMS"] = "Gegenstände"

--------------------------------------------------------------------------------
-- Options: Emotes List
--------------------------------------------------------------------------------

L["TAB_EMOTES_LIST"] = "Emote-Liste"
L["EMOTES_GRID_DESCRIPTION"] =
	"Hakt die Emotes an, aus denen die Danksagung wählen darf, wenn Euch ein Spieler außerhalb Eurer Gruppe bufft; sie nimmt jeweils eines zufällig. Emotes werden zurückgehalten, solange Ihr im Kampf seid, zaubert oder angelt."

--[[
    The emote checklist, shared by this panel and Wave to Friends' Friends and
    Guilds tabs. Its group keys are EMOTE_GROUP_ plus each Data.EMOTE_GROUPS
    entry, upper-cased.
]]
L["EMOTE_GROUP_COUNT"] = "%s (%d von %d ausgewählt)"
L["EMOTE_GROUP_TEXT"] = "Text"
L["EMOTE_GROUP_TEXT_DESCRIPTION"] = "Zeigt nur die Emote-Zeile."
L["EMOTE_GROUP_GESTURE"] = "Geste"
L["EMOTE_GROUP_GESTURE_DESCRIPTION"] = "Spielt eine kurze Animation ab."
L["EMOTE_GROUP_VOICE"] = "Stimme"
L["EMOTE_GROUP_VOICE_DESCRIPTION"] = "Spielt eine Sprachzeile ab."
L["EMOTE_GROUP_POSE"] = "Pose"
L["EMOTE_GROUP_POSE_DESCRIPTION"] = "Bleibt, bis Ihr Euch bewegt."
L["EMOTES_RESET_DESCRIPTION"] = "Setzt die Liste auf die Standard-Emotes zurück."
L["EMOTES_RESET_CONFIRM"] = "Die Emote-Liste auf die Standardwerte zurücksetzen?"

--------------------------------------------------------------------------------
-- Options: Ignored Buffs
--------------------------------------------------------------------------------

L["TAB_IGNORED_BUFFS"] = "Ignorierte Buffs"
L["IGNORED_BUFFS_DESCRIPTION"] =
	"Für Buffs auf dieser Liste gibt es nie ein Dankeschön, ganz gleich, wer sie wirkt. Eure Textmeldung und Euren Ton bekommt Ihr trotzdem."
L["IGNORED_BUFFS_ADD_RECENT"] = "Kürzlichen Buff ignorieren"
L["IGNORED_BUFFS_ADD_RECENT_DESCRIPTION"] =
	"Fügt einen Buff hinzu, der gerade auf Euch wirkt oder den Euch seit dem Einloggen ein anderer Spieler gegeben hat."
-- The first %s is the buff's icon and name, the second the player who cast it.
L["IGNORED_BUFFS_RECENT_FROM"] = "%s, von %s"
L["IGNORED_BUFFS_ADD"] = "Buff hinzufügen"
L["IGNORED_BUFFS_ADD_DESCRIPTION"] =
	"Gebt eine Zauber-ID ein oder fügt den Link eines Buffs per Shift + Linksklick in das Feld ein und drückt dann die Eingabetaste."
L["IGNORED_BUFFS_EMPTY"] = "Noch keine Buffs ignoriert. Fügt oben einen hinzu."
L["IGNORED_BUFFS_REMOVE"] = "Entfernt diesen Buff von der Liste."
L["IGNORED_BUFFS_NOT_FOUND"] = "Kein Buff für %s gefunden."
L["IGNORED_BUFFS_ALL_CHARACTERS"] = "Alle Charaktere"
L["IGNORED_BUFFS_PROMOTE_DESCRIPTION"] =
	'Verschiebt diesen Buff in die Liste "Alle Charaktere", sodass er auf keinem Charakter mehr ein Dankeschön bekommt.'

--------------------------------------------------------------------------------
-- Options: Thank You Button
--------------------------------------------------------------------------------

L["TAB_THANK_YOU_BUTTON"] = "Dankeschön-Knopf"
L["BUTTON_DESCRIPTION"] =
	"Flüstert Eurem Ziel zu und bedenkt es mit einem Emote, alles mit einem einzigen Tastendruck. Höflichkeit, automatisiert."
-- One heading per button, numbered; %d is the button's position in the list.
L["BUTTON_SECTION"] = "Dankeschön-Knopf %d"
L["BUTTON_EMOTE"] = "Emote"
L["BUTTON_EMOTE_DESCRIPTION"] =
	"Legt das Emote fest, das dieser Knopf bei Eurem Ziel ausführt, oder Keine für kein Emote."
L["BUTTON_EMOTE_NONE"] = "Keine"
-- Titles Thank You Button 1's emote checklist.
L["EMOTES_SELECT"] = "Emotes auswählen"
L["BUTTON_ICON"] = "Symbol"
L["BUTTON_ICON_DESCRIPTION"] =
	"Legt das Symbol fest, das das Makro dieses Knopfes in Eurer Makroliste und auf Euren Aktionsleisten zeigt."
-- The Icon dropdown's first choice, the macros' own icon; every other choice is a picture alone.
L["BUTTON_ICON_DEFAULT"] = "Standard"
--[[
    The toggle owns the macro in both directions, so the label is ENABLE rather
    than CREATE. Both strings carry the macro's name: with five buttons stacked,
    "which macro is this one?" should not need a hover.
]]
L["BUTTON_MACRO_ENABLE"] = 'Makro "%s" aktivieren'
L["BUTTON_MACRO_ENABLE_DESCRIPTION"] =
	"Erstellt ein Makro namens %s und löscht es wieder, sobald Ihr dies ausschaltet."
L["BUTTON_PICKUP"] = "Makro aufnehmen"
L["BUTTON_PICKUP_DESCRIPTION"] =
	"Legt das Makro %s auf Euren Mauszeiger, damit Ihr es auf eine Aktionsleiste ziehen könnt."
-- TRANSLATORS: keep {name} exactly as written; it is the token players type into the whisper.
L["BUTTON_WHISPER_DESCRIPTION"] =
	"Legt fest, was dieser Knopf Eurem Ziel zuflüstert. {name} wird zu seinem Namen. Bleibt das Feld leer, wird nichts geflüstert."
-- TRANSLATORS: %s is the token {name}, drawn in blue.
L["BUTTON_TOKENS"] = "Platzhalter: %s wem Ihr dankt"

--------------------------------------------------------------------------------
-- Options: Drive-By Buffs
--------------------------------------------------------------------------------

L["TAB_RETURN_BUFF"] = "Buffs im Vorbeigehen"
-- %s is the macro's name.
L["RETURN_BUFF_DESCRIPTION"] =
	"Bufft Spieler im Vorbeigehen. Jedes Mal, wenn Euch ein Spieler außerhalb Eurer Gruppe bufft, zielt das Makro %s auf ihn, sodass ein Tastendruck Euren Buff zurück auf ihn wirkt."
L["RETURN_BUFF_ENABLE"] = "Buffs im Vorbeigehen aktivieren"
L["RETURN_BUFF_FEATURE_DESCRIPTION"] =
	"Aktiviert das Makro und das Fenster für Buffs im Vorbeigehen. Das Makro wirkt Euren Buff auf den letzten Spieler außerhalb Eurer Gruppe, der Euch gebufft hat; das Fenster listet diese Spieler auf. Wenn Ihr dies ausschaltet, wird das Makro gelöscht und das Fenster geschlossen."
-- %s is the macro's name.
L["RETURN_BUFF_MENU_SUMMARY"] =
	'Ein Tastendruck auf Euer Makro "%s" wirkt Euren Buff auf den letzten Spieler außerhalb Eurer Gruppe, der Euch gebufft hat.'
-- %s is the player the macro casts on; %d their level.
L["RETURN_BUFF_MENU_AIMED"] = "Zielt auf %s."
L["RETURN_BUFF_MENU_AIMED_LEVEL"] = "Zielt auf %s (Stufe %d)."
L["RETURN_BUFF_MENU_NOBODY"] = "Niemand hat Euch in letzter Zeit gebufft, daher wirkt es auf Euer Ziel."
-- The first %s is the player who buffed you, %d their level; the last %s is the buff the macro casts on them.
L["RETURN_BUFF_EXAMPLE"] = "%s hat Euch zuletzt gebufft, also wirkt das Makro %s auf diesen Spieler."
L["RETURN_BUFF_EXAMPLE_LEVEL"] = "%s (Stufe %d) hat Euch zuletzt gebufft, also wirkt das Makro %s auf diesen Spieler."
L["RETURN_BUFF_NONE"] = "Dieser Charakter kennt noch keinen Buff, den er auf andere Spieler wirken kann."
-- %d is the account's macro limit; %s the macro's name.
L["RETURN_BUFF_NO_MACRO_ROOM"] =
	'Eure accountweiten Makros sind voll (%d). Löscht eines, um Platz für "%s" zu schaffen.'
L["RETURN_BUFF_HELP"] =
	"Bis Euch jemand bufft, wirkt das Makro auf Euer Ziel. Das Spiel lässt Add-ons Makros im Kampf nicht ändern, daher richtet sich das Makro bei einem Buff mitten im Kampf erst nach dem Kampf neu aus."
L["RETURN_BUFF_RANK_HELP"] =
	"Es wirkt den höchsten Rang, den die Stufe dieses Spielers erlaubt. Konnte TFTB die Stufe nicht sehen, wirkt es Euren höchsten Rang."
-- The Drive-By Buffs window: its section on the panel, its switch and settings, and its own lines.
L["RETURN_FAVOR_WINDOW_HEADER"] = 'Fenster "Buffs im Vorbeigehen"'
L["RETURN_FAVOR_WINDOW_ENABLE"] = 'Fenster "Buffs im Vorbeigehen" anzeigen'
L["RETURN_FAVOR_WINDOW_ENABLE_DESCRIPTION"] =
	"Listet Euer Ziel und die Fremden auf, die Euch kürzlich gebufft haben, mit den Buffs, die Ihr ihnen geben könnt. Klickt auf ein Symbol, um es auf sie zu wirken; per Rechtsklick nehmt Ihr einen Fremden von der Liste."
L["RETURN_FAVOR_RESET_POSITION"] = "Position zurücksetzen"
L["RETURN_FAVOR_RESET_POSITION_DESCRIPTION"] =
	'Setzt die Fenster "Buffs im Vorbeigehen" und "Good to Go holen" dorthin zurück, wo sie zuerst erscheinen.'
L["RETURN_FAVOR_SECONDS"] = "Wie lange auflisten"
L["RETURN_FAVOR_SECONDS_DESCRIPTION"] =
	"Legt fest, wie lange ein Fremder nach seinem letzten Buff auf der Liste bleibt."
L["RETURN_FAVOR_BUFFS"] = "Angebotene Buffs"
L["RETURN_FAVOR_BUFFS_DESCRIPTION"] =
	"Legt fest, welche Eurer Buffs das Makro und das Fenster anbieten. Jeder Spieler bekommt nur die, die zu seiner Klasse und Stufe passen. Jeder Charakter hat seine eigene Liste."
L["RETURN_FAVOR_GOOD_TO_GO"] =
	"Der Buff-Dienst von Good to Go listet diese Spieler auf, daher bleibt dieses Fenster verborgen."
L["RETURN_FAVOR_CLOSED"] =
	"Ihr habt das Fenster geschlossen. Es kommt beim nächsten Einloggen zurück oder wenn Ihr dies aus- und wieder einschaltet."
-- The window's and the mini-map menu's row that puts the macro on the cursor for an action bar, and its switch.
L["RETURN_FAVOR_MACRO_ROW"] = '"Buffs im Vorbeigehen" auf Eure Leisten legen'
L["RETURN_FAVOR_MACRO_REMINDER"] = "Makro-Erinnerung anzeigen"
L["RETURN_FAVOR_MACRO_REMINDER_DESCRIPTION"] =
	"Zeigt im Fenster und im Minikartenmenü eine Zeile, mit der Ihr das Makro auf Eure Aktionsleisten legt, bis es auf einer liegt."
L["RETURN_FAVOR_OPTIONS"] = "Optionen"
-- An icon's tooltip: CAST is its Click, %s who the cast lands on; TAKE_OFF is its Right-Click; CLICK is the gray hint beside CAST.
L["RETURN_FAVOR_TOOLTIP_CAST"] = "Auf %s wirken"
L["RETURN_FAVOR_TOOLTIP_TAKE_OFF"] = "Von der Liste entfernen"
L["RETURN_FAVOR_CLICK"] = "Klick"
-- The mini-map menu's switch for the window, under Drive-By Buffs.
L["RETURN_FAVOR_MENU_WINDOW"] = "Fenster"
-- The mini-map menu's last line under Drive-By Buffs, and the title of the window it opens.
L["GET_GOOD_TO_GO"] = "Good to Go holen"
L["GET_GOOD_TO_GO_ABOUT"] = '"Buffs im Vorbeigehen" ist eine schlanke Version des Buff-Diensts aus Good to Go.'
L["GET_GOOD_TO_GO_MORE"] =
	"Ihr wollt mit weniger Vorbereitung raidbereit sein? Good to Go hält Eure Taschen gefüllt, entdeckt fehlende Buffs und hält Eure Verbrauchsgüter- und Zaubermakros auf dem neuesten Stand."
-- Sits right above the box holding Good to Go's CurseForge link.
L["GET_GOOD_TO_GO_LINK"] = "Holt Euch das vollständige Add-on auf CurseForge."
-- %s is the copy keys, Ctrl+C or Cmd+C.
L["GET_GOOD_TO_GO_COPY"] = "Drückt %s, um den Link zu kopieren."

--------------------------------------------------------------------------------
-- Options: Wave to Friends
--------------------------------------------------------------------------------

L["TAB_WAVE_TO_FRIENDS"] = "Freundesgruß"
L["WAVE_ENABLE"] = "Freundesgruß aktivieren"
L["WAVE_ENABLE_DESCRIPTION"] =
	"Aktiviert ein Emote für Freunde und Gildenmitglieder, wenn Ihr mit der Maus über sie fahrt."
L["WAVE_DESCRIPTION"] =
	"Grüßt Freunde und Gildenmitglieder draußen in der Welt mit einem Emote, wenn Ihr mit der Maus über sie fahrt."
L["WAVE_RULES"] = "Nie Eure Gruppe oder Euren Schlachtzug, und nie, solange Ihr im Kampf seid, zaubert oder angelt."
L["WAVE_RESTING_ENABLE"] = "Nur in der Stadt"
L["WAVE_RESTING_ENABLE_DESCRIPTION"] = "Winkt nur, während Ihr Euch ausruht, in einer Stadt oder einem Gasthaus."
L["WAVE_COOLDOWN"] = "Abklingzeit für denselben Spieler"
L["WAVE_COOLDOWN_DESCRIPTION"] = "Legt fest, wie lange es dauert, bis derselbe Spieler erneut begrüßt werden kann."
-- %s is the default emotes' slash commands, as the client names them.
L["WAVE_EMOTES_RESET_DEFAULTS_DESCRIPTION"] = "Setzt die Liste auf ausschließlich %s zurück."

-- Custom List
L["WAVE_TAB_CUSTOM"] = "Eigene Liste"
L["WAVE_CUSTOM_DESCRIPTION"] =
	"Spieler, die immer ihr eigenes Emote bekommen, sogar vor Freunden und Gilden. Wählt Keine, um jemanden nie mit einem Emote zu bedenken."
-- One of these two follows WAVE_CUSTOM_DESCRIPTION: realm clients, then WoW Forever, which has no realms.
L["WAVE_CUSTOM_NAMES_REALM"] = "Name-Realm passt nur auf diesen Realm; ein Name ohne Realm passt auf jeden Realm."
L["WAVE_CUSTOM_NAMES_FOREVER"] =
	"Ein vollständiger Name passt auf einen Charakter; ein Vorname allein passt auf alle, die ihn tragen."
L["WAVE_CUSTOM_ENABLE"] = "Eigene Liste aktivieren"
L["WAVE_CUSTOM_ENABLE_DESCRIPTION"] = "Verwendet die Namen unten vor Freunden und Gilden."
L["WAVE_CUSTOM_OFF_WARNING"] = "Die eigene Liste ist aus, daher bekommt niemand unten sein Emote."
L["WAVE_CUSTOM_ADD"] = "Spieler hinzufügen"
L["WAVE_CUSTOM_ADD_DESCRIPTION"] =
	"Gebt einen Namen oder Name-Realm ein und drückt dann die Eingabetaste. Trennt mehrere Namen mit Kommas."
L["WAVE_CUSTOM_ADD_DESCRIPTION_FOREVER"] =
	"Gebt einen vollständigen Namen oder einen Vornamen ein und drückt dann die Eingabetaste. Trennt mehrere Namen mit Kommas."
L["WAVE_CUSTOM_EMPTY"] = "Noch keine Spieler. Fügt oben einen hinzu."
L["WAVE_CUSTOM_EMOTE_DESCRIPTION"] =
	"Legt das Emote für diesen Spieler fest, oder Keine, um ihn nie mit einem Emote zu bedenken."
L["WAVE_CUSTOM_REMOVE"] = "Entfernt diesen Spieler von der Liste."

-- Friends
L["WAVE_TAB_FRIENDS"] = "Freunde"
L["WAVE_FRIENDS_ENABLE"] = "Freunden zuwinken"
L["WAVE_FRIENDS_ENABLE_DESCRIPTION"] = "Grüßt Charaktere auf Eurer Freundesliste."
L["WAVE_BNET_ENABLE"] = "Battle.net-Freunde einbeziehen"
L["WAVE_BNET_ENABLE_DESCRIPTION"] = "Grüßt auch die Charaktere, die Eure Battle.net-Freunde gerade spielen."
L["WAVE_FRIENDS_EMOTES_DESCRIPTION"] =
	"Hakt die Emotes an, aus denen für Freunde gewählt wird; jeweils eines wird zufällig genommen."

-- Guilds
L["WAVE_TAB_GUILDS"] = "Gilden"
L["WAVE_MY_GUILD_ENABLE"] = "Meiner Gilde zuwinken"
L["WAVE_MY_GUILD_ENABLE_DESCRIPTION"] = "Grüßt Mitglieder der Gilde, in der Ihr seid."
L["WAVE_GUILD_ADD"] = "Gilde hinzufügen"
L["WAVE_GUILD_ADD_DESCRIPTION"] =
	"Gebt den Namen einer Gilde ein und drückt dann die Eingabetaste. Trennt mehrere Gilden mit Kommas. Groß- und Kleinschreibung spielt keine Rolle."
L["WAVE_GUILDS_EMPTY"] = "Noch keine anderen Gilden. Fügt oben eine hinzu."
L["WAVE_GUILD_REMOVE"] = "Entfernt diese Gilde von der Liste."
L["WAVE_GUILDS_EMOTES_DESCRIPTION"] =
	"Hakt die Emotes an, aus denen für Gildenmitglieder gewählt wird; jeweils eines wird zufällig genommen."

--------------------------------------------------------------------------------
-- Options: Whisper Message Row
--------------------------------------------------------------------------------

-- The caption beside every whisper box, on Give Thanks, Good News and each Thank You Button; Give Thanks has several boxes, so its caption is plural.
L["WHISPER_MESSAGE"] = "Flüsternachricht"
L["WHISPER_MESSAGES"] = "Flüsternachrichten"
L["WHISPER_RANDOM"] = "Eine wird zufällig gewählt; ein leeres Feld wird übersprungen."
-- Every Reset row's button, a whisper box's included.
L["OPTIONS_RESET"] = "Zurücksetzen"
L["WHISPER_MESSAGE_RESET_DESCRIPTION"] = "Setzt die Flüsternachricht auf den Standardtext zurück."
-- Give Thanks' Reset, over its three message boxes.
L["WHISPER_MESSAGES_RESET_DESCRIPTION"] =
	"Setzt die erste Nachricht auf den Standardtext zurück und leert die beiden anderen."
L["WHISPER_MESSAGES_RESET_CONFIRM"] =
	"Alle drei Nachrichten zurücksetzen? Die erste erhält wieder den Standardtext, die beiden anderen werden geleert."

-- The whisper composer around every editable whisper's box, on Give Thanks and Good News.
L["SEND_MESSAGES_IN"] = "Nachrichten senden auf"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"Legt fest, in welcher Sprache TFTB anderen Spielern schreibt. Bei einer anderen Sprache wird deren Standardtext eingesetzt, außer Ihr habt einen eigenen geschrieben."
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"Wird an jede Nachricht von TFTB angehängt, damit andere Spieler erkennen, dass sie von einem Add-on stammt."
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["WHISPER_TOKENS"] = "Platzhalter: %s der Buff, %s wer ihn gewirkt hat"
L["WHISPER_TOO_LONG"] = "Zu lang, daher wird stattdessen der Standardtext gesendet."
L["WHISPER_TEST"] = "Test an mich senden"
L["WHISPER_TEST_DESCRIPTION"] = "Flüstert Euch das Beispiel zu, damit Ihr es genau so seht wie andere Spieler."

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

-- The words every feature's state and every switch show.
L["MENU_ON"] = "An"
L["MENU_OFF"] = "Aus"
-- The Drive-By Buffs Window row while its close button has the window hidden.
L["MENU_CLOSED"] = "Geschlossen"
L["MENU_TOGGLE"] = "Umschalten"

-- %d is how many more buffs the list leaves out.
L["MENU_MORE"] = "%d weitere"

-- The button click that does what a menu row does, gray at the row's right.
L["MENU_CLICK_RIGHT"] = "Rechtsklick"

-- The menu's Options row.
L["MENU_OPTIONS"] = "TFTB-Optionen"

-- Give Thanks: the switches, named without their Enable.
L["MENU_PRAISE_DELAY"] = "Dank-Verzögerung"
L["MENU_WHISPER"] = "Danksagungs-Flüstern"
L["MENU_PRINT"] = "Textmeldungen"
L["MENU_SOUND"] = "Soundeffekte"
-- The heading over the Dispels & Cures switch: what else Give Thanks gives thanks for.
L["MENU_ALSO_THANKS"] = "Dankt auch für"

-- %d is how many emotes the Emotes List has checked.
L["MENU_CHECKED"] = "%d ausgewählt"
L["MENU_CHOOSE_EMOTES"] = "Emotes auswählen"
L["MENU_RECENT"] = "Letzte Buffs"
L["MENU_RECENT_HELP"] = "Klickt, um diesen Buff auf diesem Charakter zu ignorieren."
L["MENU_RECENT_EMPTY"] = "Noch keine Buffs von anderen Spielern."
L["MENU_IGNORED_HELP"] = "Klickt, um diesen Buff nicht mehr zu ignorieren."
L["MENU_IGNORED_EMPTY"] = "Noch keine Buffs ignoriert."

-- %s is the buff's link.
L["MENU_IGNORED_PRINT"] = "%s zu den ignorierten Buffs hinzugefügt."
L["MENU_UNIGNORED_PRINT"] = "%s aus den ignorierten Buffs entfernt."

-- Wave to Friends.
L["MENU_WAVE_WHEN"] = "Wann winken"
L["MENU_WHO_WAVES"] = "Wer gegrüßt wird"
L["MENU_EDIT_CUSTOM"] = "Eigene Liste bearbeiten"

--------------------------------------------------------------------------------
-- Defaults
--------------------------------------------------------------------------------

-- The Thank You Button whisper's default, in the client's own language; Give Thanks' and Good News' defaults live in Data/Message-Languages.lua.
L["DEFAULT_WHISPER"] = "Danke, du bist spitze! (="
