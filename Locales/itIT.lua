local L = LibStub("AceLocale-3.0"):NewLocale("TFTB", "itIT")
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
	"Versione %s. Le impostazioni (inclusa l'opzione per disabilitare questo messaggio) si trovano in Opzioni > AddOn > Thanks for the Buff (TFTB). Ti piace questo add-on? Dillo a un amico, aggiungilo ai preferiti su CurseForge o lasciagli una Star su GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] =
	"Per precauzione, l'interfaccia delle opzioni non può essere aperta durante il combattimento."

-- Buff print out: the player's name, then the buff they cast on you.
L["MESSAGE_BUFFED"] = "%s ti ha potenziato con %s!"
-- %s is the Drive-By Buffs macro's name.
L["MESSAGE_BUFFED_RETURN"] = 'Premi la tua macro "%s" per ricambiare il potenziamento.'
-- Dispels & Cures print out: the player's name, then the spell they cleared your debuff with.
L["MESSAGE_CURED"] = "%s ti ha curato con %s!"

-- Thank You Button
L["MESSAGE_SELECT_PLAYER"] = "Prima prendi un giocatore come bersaglio."
L["MESSAGE_CANT_THANK_SELF"] = "Non puoi ringraziare te stesso!"

--------------------------------------------------------------------------------
-- Text Fragments
--------------------------------------------------------------------------------

L["UNKNOWN_SPELL"] = "Incantesimo sconosciuto"
L["SAMPLE_EXAMPLE"] = "Esempio"
-- The cooldown choice shared by Give Thanks and Wave to Friends.
L["ONCE_PER_SESSION"] = "Una volta per sessione"

--------------------------------------------------------------------------------
-- Options: Main Panel
--------------------------------------------------------------------------------

L["OPTIONS_WELCOME_TOGGLE"] = "Abilita messaggio di benvenuto"
L["OPTIONS_WELCOME_DESCRIPTION"] = "Mostra un messaggio visibile solo a te quando accedi."
L["OPTIONS_ENABLE_MINIMAP"] = "Abilita pulsante della minimappa"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] =
	"Mostra il pulsante di TFTB sulla minimappa. Passandoci sopra il mouse si apre un menu con tutto ciò che fa il pulsante."
L["OPTIONS_DESCRIPTION"] =
	"Ringrazia automaticamente con un'emote o un sussurro i giocatori che ti potenziano, ricambia il potenziamento con un solo tasto, fai sapere ai giocatori cosa hai appena lanciato su di loro, saluta con la mano amici e compagni di gilda, e ringrazia chiunque tu abbia come bersaglio con un clic."
L["OPTIONS_FEATURES_HEADER"] = "Funzionalità"
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/tftb"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Apre l'interfaccia delle opzioni di questo add-on."

-- Looking for Other Features?
L["OPTIONS_GOOD_TO_GO_HEADER"] = "Cerchi altre funzionalità?"
L["OPTIONS_GOOD_TO_GO_DESCRIPTION"] =
	"Alcune funzionalità sono state spostate nel nostro nuovo add-on, Good to Go. Lo trovi su CurseForge o Wago."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Aiuta Thanks for the Buff (TFTB) a salire di livello"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Questo add-on è stato creato da giocatori che amano questo gioco e vogliono renderlo il più divertente possibile per tutti. Non chiederemo mai donazioni. La vera soddisfazione è sapere che il nostro lavoro rende il gioco un po' migliore per te. Se è così, ci farebbe piacere saperlo!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Ecco alcuni modi in cui puoi aiutarci a raggiungere più giocatori."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Condividi un feedback: hai trovato un bug o hai un'idea? Faccelo sapere su Discord. Il tuo feedback ci aiuta a migliorare l'add-on e le pull request sono sempre benvenute."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Dillo a un amico: conosci qualcuno a cui potrebbe piacere questo add-on? Parlagliene. Il passaparola aiuta più giocatori a scoprire ottimi add-on."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Aggiungilo ai preferiti su CurseForge: apri il link di CurseForge qui sotto, accedi e clicca sulla stella sotto il pulsante Download. I preferiti aiutano più giocatori a scoprire l'add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Lascia una Star su GitHub: apri il link di GitHub qui sotto, accedi e clicca su Star in alto a destra. Le Star aiutano il progetto a ottenere l'accesso a più strumenti di sviluppo gratuiti."
L["OPTIONS_LEVEL_UP_THANKS"] = "Grazie per aver scelto Thanks for the Buff (TFTB)!"

L["OPTIONS_FEEDBACK"] = "Feedback e supporto"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Link per feedback e supporto"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Per copiare un link, clicca nel suo riquadro, poi premi Ctrl+A e Ctrl+C."
L["OPTIONS_VERSION"] = "Versione %s"

--------------------------------------------------------------------------------
-- Options: Give Thanks
--------------------------------------------------------------------------------

L["TAB_GIVE_THANKS"] = "Ringraziamenti"
L["GIVE_THANKS_ENABLE"] = "Abilita i ringraziamenti"
L["GIVE_THANKS_ENABLE_DESCRIPTION"] =
	"Attiva i ringraziamenti per i potenziamenti ricevuti da giocatori fuori dal tuo gruppo."
L["GIVE_THANKS_DESCRIPTION"] = "Ringrazia i giocatori fuori dal tuo gruppo quando ti potenziano nel mondo aperto."
-- Shown on the Emotes List and Ignored Buffs pages while Give Thanks is off.
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GIVE_THANKS_LIST_PAUSED"] =
	"La funzione %s è disattivata, quindi questa lista non viene usata. Il suo interruttore è nella pagina %s."

-- Thanks Limits
L["PRAISE_HEADER"] = "Limiti dei ringraziamenti"
L["PRAISE_DESCRIPTION"] =
	"Queste impostazioni trattengono sia l'emote sia il sussurro, così un'ondata di potenziamenti non diventa mai spam."
-- The dropdown values carry the unit, so these labels do not repeat it.
L["GIVE_THANKS_OVERALL_COOLDOWN"] = "Recupero dei ringraziamenti"
L["GIVE_THANKS_OVERALL_COOLDOWN_DESCRIPTION"] =
	"Imposta il ritardo tra un giro di ringraziamenti e il successivo, chiunque ti abbia potenziato. Con Disattivo si ringrazia per ogni potenziamento."
L["GIVE_THANKS_SOURCE_COOLDOWN"] = "Recupero per lo stesso giocatore"
L["GIVE_THANKS_SOURCE_COOLDOWN_DESCRIPTION"] =
	"Imposta il ritardo tra i ringraziamenti rivolti allo stesso giocatore. Con Disattivo si ringrazia per ogni potenziamento."
L["GIVE_THANKS_MIN_DURATION"] = "Durata minima del potenziamento"
L["GIVE_THANKS_MIN_DURATION_DESCRIPTION"] =
	"Ignora i potenziamenti più brevi di questo valore. Con Disattivo si reagisce a ogni potenziamento."
L["PRAISE_DELAY_ENABLE"] = "Abilita ritardo del ringraziamento"
L["PRAISE_DELAY_DESCRIPTION"] =
	"Attende un momento prima del sussurro e dell'emote, così il tuo ringraziamento non arriva nello stesso istante del potenziamento. Le notifiche non vengono influenzate."
L["PRAISE_DELAY_LENGTH_DESCRIPTION"] = "Imposta quanto attendere prima di inviare il sussurro e l'emote."

-- Emotes
L["GIVE_THANKS_EMOTES_DESCRIPTION"] = "La funzione Ringraziamenti invia a caso una delle tue emote selezionate."

-- Dispels & Cures
L["DISPELS_HEADER"] = "Dissoluzioni e cure"
L["DISPELS_DESCRIPTION"] =
	"Ringrazia i giocatori fuori dal tuo gruppo quando ti tolgono un effetto negativo, proprio come per un potenziamento."
-- Follows DISPELS_DESCRIPTION on the one client where it only works out of combat.
L["DISPELS_OUT_OF_COMBAT"] = "Funziona solo fuori dal combattimento."
L["DISPELS_ENABLE"] = "Abilita Dissoluzioni e cure"
L["DISPELS_ENABLE_DESCRIPTION"] =
	"Ringrazia un giocatore fuori dal tuo gruppo che dissolve o cura un effetto negativo su di te."

-- Give Thanks Whisper
L["GIVE_THANKS_WHISPER_HEADER"] = "Sussurro di ringraziamento"
L["GIVE_THANKS_WHISPER_ENABLE"] = "Abilita il sussurro di ringraziamento"
L["PRAISE_WHISPER_DESCRIPTION"] = "Sussurra un ringraziamento al giocatore che ti ha potenziato."
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["PRAISE_WHISPER_MESSAGE_DESCRIPTION"] =
	"Imposta cosa sussurra TFTB al giocatore che ti ha potenziato. {spell} viene sostituito dal potenziamento e {name} dal suo nome. Se il campo resta vuoto, non viene inviato alcun sussurro."

-- Notifications
L["NOTIFICATIONS_HEADER"] = "Notifiche"
L["NOTIFICATIONS_DESCRIPTION"] = "Ciò che ricevi solo tu. Un messaggio di testo, un suono o entrambi."
L["NOTIFICATIONS_PRINT_ENABLE"] = "Abilita messaggi di testo"
L["NOTIFICATIONS_PRINT_DESCRIPTION"] = "Mostra un messaggio visibile solo a te quando ricevi un potenziamento."
L["NOTIFICATIONS_SOUND_ENABLE"] = "Abilita effetti sonori"
L["NOTIFICATIONS_SOUND_DESCRIPTION"] = "Riproduce un suono quando ricevi un potenziamento. Lo senti solo tu."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Riproduce subito questo suono, che il suono sia attivo o no."

--------------------------------------------------------------------------------
-- Options: Good News
--------------------------------------------------------------------------------

L["TAB_GOOD_NEWS"] = "Buone notizie"
L["GOOD_NEWS_ENABLE"] = "Abilita le buone notizie"
L["GOOD_NEWS_ENABLE_DESCRIPTION"] = "Attiva un sussurro che dice ai giocatori cosa hai appena lanciato su di loro."
L["GOOD_NEWS_DESCRIPTION"] =
	"Fai sapere ai giocatori cosa hai appena lanciato su di loro e, per i potenziamenti brevi, quanto dura, così possono sfruttarlo al meglio."
L["GOOD_NEWS_SCOPE"] = "Chi lo riceve"
L["GOOD_NEWS_SCOPE_DESCRIPTION"] =
	"Imposta chi riceve un sussurro di Buone notizie. Chiunque su cui lanci un'abilità monitorata, o solo il tuo gruppo o la tua incursione."
L["GOOD_NEWS_SCOPE_ALWAYS"] = "Chiunque"
L["GOOD_NEWS_SCOPE_GROUP"] = "Solo membri del gruppo"
L["GOOD_NEWS_WHISPER_HEADER"] = "Sussurro delle buone notizie"
L["GOOD_NEWS_WHISPER_DESCRIPTION"] =
	"Ciò che riceve il giocatore su cui lanci. Solo le abilità selezionate in Abilità monitorate ne inviano uno."
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["GOOD_NEWS_MESSAGE_DESCRIPTION"] =
	"Imposta cosa sussurra TFTB al giocatore su cui lanci. {spell} viene sostituito da ciò che hai lanciato, più la sua durata quando è inferiore a un minuto, e {name} dal suo nome. Se il campo resta vuoto, non viene inviato alcun sussurro."
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["GOOD_NEWS_TOKENS"] = "Segnaposto: %s ciò che lanci, %s chi l'ha ricevuto"

-- Tracked Abilities
L["TAB_GOOD_NEWS_ABILITIES"] = "Abilità monitorate"
L["GOOD_NEWS_ABILITIES_DESCRIPTION"] =
	"Buone notizie invia un sussurro sulle abilità selezionate qui quando le lanci su un altro giocatore."
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GOOD_NEWS_ABILITIES_PAUSED"] =
	"La funzione %s è disattivata, quindi non viene ancora sussurrato nulla. Il suo interruttore è nella pagina %s."
-- The heading over the rows no class owns: scrolls, and abilities cast by a trinket's pet.
L["GOOD_NEWS_ITEMS"] = "Oggetti"

--------------------------------------------------------------------------------
-- Options: Emotes List
--------------------------------------------------------------------------------

L["TAB_EMOTES_LIST"] = "Elenco emote"
L["EMOTES_GRID_DESCRIPTION"] =
	"Seleziona le emote tra cui la funzione Ringraziamenti può scegliere quando un giocatore fuori dal tuo gruppo ti potenzia; ne usa una a caso. Le emote vengono trattenute mentre sei in combattimento, stai lanciando un incantesimo o stai pescando."

--[[
    The emote checklist, shared by this panel and Wave to Friends' Friends and
    Guilds tabs. Its group keys are EMOTE_GROUP_ plus each Data.EMOTE_GROUPS
    entry, upper-cased.
]]
L["EMOTE_GROUP_COUNT"] = "%s (%d di %d selezionate)"
L["EMOTE_GROUP_TEXT"] = "Testo"
L["EMOTE_GROUP_TEXT_DESCRIPTION"] = "Mostra solo la riga dell'emote."
L["EMOTE_GROUP_GESTURE"] = "Gesto"
L["EMOTE_GROUP_GESTURE_DESCRIPTION"] = "Riproduce una breve animazione."
L["EMOTE_GROUP_VOICE"] = "Voce"
L["EMOTE_GROUP_VOICE_DESCRIPTION"] = "Riproduce una battuta parlata."
L["EMOTE_GROUP_POSE"] = "Posa"
L["EMOTE_GROUP_POSE_DESCRIPTION"] = "Dura finché non ti muovi."
L["EMOTES_RESET_DESCRIPTION"] = "Riporta l'elenco alle emote predefinite."
L["EMOTES_RESET_CONFIRM"] = "Ripristinare l'elenco delle emote ai valori predefiniti?"

--------------------------------------------------------------------------------
-- Options: Ignored Buffs
--------------------------------------------------------------------------------

L["TAB_IGNORED_BUFFS"] = "Potenziamenti ignorati"
L["IGNORED_BUFFS_DESCRIPTION"] =
	"I potenziamenti in questo elenco non ricevono mai un ringraziamento, chiunque li lanci. Ricevi comunque il tuo messaggio di testo e il suono."
L["IGNORED_BUFFS_ADD_RECENT"] = "Ignora potenziamento recente"
L["IGNORED_BUFFS_ADD_RECENT_DESCRIPTION"] =
	"Aggiunge un potenziamento che hai addosso in questo momento, o uno che un altro giocatore ti ha dato da quando hai effettuato l'accesso."
-- The first %s is the buff's icon and name, the second the player who cast it.
L["IGNORED_BUFFS_RECENT_FROM"] = "%s, da %s"
L["IGNORED_BUFFS_ADD"] = "Aggiungi potenziamento"
L["IGNORED_BUFFS_ADD_DESCRIPTION"] =
	"Digita un ID incantesimo, oppure fai Maiusc + clic sinistro sul link di un potenziamento per inserirlo nel campo, poi premi Invio."
L["IGNORED_BUFFS_EMPTY"] = "Nessun potenziamento ignorato per ora. Aggiungine uno qui sopra."
L["IGNORED_BUFFS_REMOVE"] = "Rimuove questo potenziamento dall'elenco."
L["IGNORED_BUFFS_NOT_FOUND"] = "Nessun potenziamento trovato per %s."
L["IGNORED_BUFFS_ALL_CHARACTERS"] = "Tutti i personaggi"
L["IGNORED_BUFFS_PROMOTE_DESCRIPTION"] =
	"Sposta questo potenziamento nell'elenco Tutti i personaggi, così non viene ringraziato su nessun personaggio."

--------------------------------------------------------------------------------
-- Options: Thank You Button
--------------------------------------------------------------------------------

L["TAB_THANK_YOU_BUTTON"] = "Pulsante di ringraziamento"
L["BUTTON_DESCRIPTION"] =
	"Sussurra al tuo bersaglio e rivolgigli un'emote con un solo tasto. Buone maniere, automatizzate."
-- One heading per button, numbered; %d is the button's position in the list.
L["BUTTON_SECTION"] = "Pulsante di ringraziamento %d"
L["BUTTON_EMOTE"] = "Emote"
L["BUTTON_EMOTE_DESCRIPTION"] =
	"Imposta l'emote che questo pulsante esegue sul tuo bersaglio, oppure Nessuna per non usare alcuna emote."
L["BUTTON_EMOTE_NONE"] = "Nessuna"
-- Titles Thank You Button 1's emote checklist.
L["EMOTES_SELECT"] = "Scegli le emote"
L["BUTTON_ICON"] = "Icona"
L["BUTTON_ICON_DESCRIPTION"] =
	"Imposta l'icona che la macro di questo pulsante mostra nell'elenco delle macro e sulle barre delle azioni."
-- The Icon dropdown's first choice, the macros' own icon; every other choice is a picture alone.
L["BUTTON_ICON_DEFAULT"] = "Predefinita"
--[[
    The toggle owns the macro in both directions, so the label is ENABLE rather
    than CREATE. Both strings carry the macro's name: with five buttons stacked,
    "which macro is this one?" should not need a hover.
]]
L["BUTTON_MACRO_ENABLE"] = 'Abilita la macro "%s"'
L["BUTTON_MACRO_ENABLE_DESCRIPTION"] =
	"Crea una macro chiamata %s e la elimina di nuovo quando disattivi questa opzione."
L["BUTTON_PICKUP"] = "Prendi macro"
L["BUTTON_PICKUP_DESCRIPTION"] = "Mette la macro %s sul cursore, così puoi trascinarla su una barra delle azioni."
-- TRANSLATORS: keep {name} exactly as written; it is the token players type into the whisper.
L["BUTTON_WHISPER_DESCRIPTION"] =
	"Imposta cosa sussurra questo pulsante al tuo bersaglio. {name} diventa il suo nome. Se il campo resta vuoto, non viene inviato alcun sussurro."
-- TRANSLATORS: %s is the token {name}, drawn in blue.
L["BUTTON_TOKENS"] = "Segnaposto: %s chi stai ringraziando"

--------------------------------------------------------------------------------
-- Options: Drive-By Buffs
--------------------------------------------------------------------------------

L["TAB_RETURN_BUFF"] = "Potenziamenti al volo"
-- %s is the macro's name.
L["RETURN_BUFF_DESCRIPTION"] =
	"Potenzia i giocatori al volo. Ogni volta che un giocatore fuori dal tuo gruppo ti potenzia, la macro %s punta su di lui, così una pressione gli rilancia il tuo potenziamento."
L["RETURN_BUFF_ENABLE"] = "Abilita Potenziamenti al volo"
L["RETURN_BUFF_FEATURE_DESCRIPTION"] =
	"Attiva la macro e la finestra Potenziamenti al volo. La macro lancia il tuo potenziamento sull'ultimo giocatore fuori dal tuo gruppo che ti ha potenziato; la finestra elenca i giocatori che l'hanno fatto. Disattivando questa opzione, la macro viene eliminata e la finestra si chiude."
-- %s is the macro's name.
L["RETURN_BUFF_MENU_SUMMARY"] =
	'Una pressione della tua macro "%s" lancia il tuo potenziamento sull\'ultimo giocatore fuori dal tuo gruppo che ti ha potenziato.'
-- %s is the player the macro casts on; %d their level.
L["RETURN_BUFF_MENU_AIMED"] = "Punta su %s."
L["RETURN_BUFF_MENU_AIMED_LEVEL"] = "Punta su %s (livello %d)."
L["RETURN_BUFF_MENU_NOBODY"] = "Nessuno ti ha potenziato ultimamente, quindi lancia sul tuo bersaglio."
-- The first %s is the player who buffed you, %d their level; the last %s is the buff the macro casts on them.
L["RETURN_BUFF_EXAMPLE"] = "%s è stato l'ultimo a potenziarti, quindi la macro gli lancia %s."
L["RETURN_BUFF_EXAMPLE_LEVEL"] = "%s (livello %d) è stato l'ultimo a potenziarti, quindi la macro gli lancia %s."
L["RETURN_BUFF_NONE"] = "Questo personaggio non conosce ancora nessun potenziamento da lanciare su altri giocatori."
-- %d is the account's macro limit; %s the macro's name.
L["RETURN_BUFF_NO_MACRO_ROOM"] =
	'Le tue macro generali dell\'account sono piene (%d). Eliminane una per fare spazio a "%s".'
L["RETURN_BUFF_HELP"] =
	"Finché nessuno ti potenzia, la macro lancia sul tuo bersaglio. Il gioco non permette agli add-on di modificare le macro in combattimento, quindi un potenziamento ricevuto durante uno scontro sposta la macro alla fine del combattimento."
L["RETURN_BUFF_RANK_HELP"] =
	"Lancia il grado più alto che il livello di quel giocatore consente. Se TFTB non ha potuto vedere il suo livello, lancia il tuo grado più alto."
-- The Drive-By Buffs window: its section on the panel, its switch and settings, and its own lines.
L["RETURN_FAVOR_WINDOW_HEADER"] = "Finestra Potenziamenti al volo"
L["RETURN_FAVOR_WINDOW_ENABLE"] = "Mostra la finestra Potenziamenti al volo"
L["RETURN_FAVOR_WINDOW_ENABLE_DESCRIPTION"] =
	"Elenca il tuo bersaglio e gli sconosciuti che ti hanno potenziato di recente, con i potenziamenti che puoi dare loro. Clicca un'icona per lanciarla su di loro; fai clic destro per togliere uno sconosciuto dalla lista."
L["RETURN_FAVOR_RESET_POSITION"] = "Ripristina posizione"
L["RETURN_FAVOR_RESET_POSITION_DESCRIPTION"] =
	"Riporta le finestre Potenziamenti al volo e Ottieni Good to Go dove appaiono la prima volta."
L["RETURN_FAVOR_SECONDS"] = "Durata nella lista"
L["RETURN_FAVOR_SECONDS_DESCRIPTION"] =
	"Imposta per quanto tempo uno sconosciuto resta nella lista dopo il suo ultimo potenziamento."
L["RETURN_FAVOR_BUFFS"] = "Potenziamenti da offrire"
L["RETURN_FAVOR_BUFFS_DESCRIPTION"] =
	"Imposta quali dei tuoi potenziamenti offrono la macro e la finestra. Ogni giocatore riceve solo quelli adatti alla sua classe e al suo livello. Ogni personaggio ha la sua lista."
L["RETURN_FAVOR_GOOD_TO_GO"] =
	"Il Turno dei potenziamenti di Good to Go elenca questi giocatori, quindi questa finestra resta nascosta."
L["RETURN_FAVOR_CLOSED"] =
	"Hai chiuso la finestra. Torna al prossimo accesso, o quando disattivi e riattivi questa opzione."
-- The window's and the mini-map menu's row that puts the macro on the cursor for an action bar, and its switch.
L["RETURN_FAVOR_MACRO_ROW"] = 'Metti "Potenziamenti al volo" sulle tue barre'
L["RETURN_FAVOR_MACRO_REMINDER"] = "Mostra promemoria macro"
L["RETURN_FAVOR_MACRO_REMINDER_DESCRIPTION"] =
	"Mostra nella finestra e nel menu della minimappa una riga per mettere la macro sulle tue barre delle azioni, finché non è su una di esse."
L["RETURN_FAVOR_OPTIONS"] = "Opzioni"
-- An icon's tooltip: CAST is its Click, %s who the cast lands on; TAKE_OFF is its Right-Click; CLICK is the gray hint beside CAST.
L["RETURN_FAVOR_TOOLTIP_CAST"] = "Lancia su %s"
L["RETURN_FAVOR_TOOLTIP_TAKE_OFF"] = "Rimuovi dalla lista"
L["RETURN_FAVOR_CLICK"] = "Clic"
-- The mini-map menu's switch for the window, under Drive-By Buffs.
L["RETURN_FAVOR_MENU_WINDOW"] = "Finestra"
-- The mini-map menu's last line under Drive-By Buffs, and the title of the window it opens.
L["GET_GOOD_TO_GO"] = "Ottieni Good to Go"
L["GET_GOOD_TO_GO_ABOUT"] = "Potenziamenti al volo è una versione leggera del Turno dei potenziamenti di Good to Go."
L["GET_GOOD_TO_GO_MORE"] =
	"Vuoi essere pronto per l'incursione con meno preparativi? Good to Go tiene le tue borse rifornite, individua i potenziamenti mancanti e mantiene aggiornate le tue macro di consumabili e incantesimi."
-- Sits right above the box holding Good to Go's CurseForge link.
L["GET_GOOD_TO_GO_LINK"] = "Scarica l'add-on completo da CurseForge."
-- %s is the copy keys, Ctrl+C or Cmd+C.
L["GET_GOOD_TO_GO_COPY"] = "Premi %s per copiare il link."

--------------------------------------------------------------------------------
-- Options: Wave to Friends
--------------------------------------------------------------------------------

L["TAB_WAVE_TO_FRIENDS"] = "Saluto agli amici"
L["WAVE_ENABLE"] = "Abilita il saluto agli amici"
L["WAVE_ENABLE_DESCRIPTION"] = "Attiva un'emote per amici e compagni di gilda quando passi il mouse sopra di loro."
L["WAVE_DESCRIPTION"] =
	"Saluta amici e compagni di gilda con un'emote quando passi il mouse sopra di loro in giro per il mondo."
L["WAVE_RULES"] =
	"Mai il tuo gruppo o la tua incursione, e mai mentre sei in combattimento, stai lanciando un incantesimo o stai pescando."
L["WAVE_RESTING_ENABLE"] = "Solo in città"
L["WAVE_RESTING_ENABLE_DESCRIPTION"] = "Saluta solo mentre riposi, in una città o in una locanda."
L["WAVE_COOLDOWN"] = "Recupero per lo stesso giocatore"
L["WAVE_COOLDOWN_DESCRIPTION"] =
	"Imposta quanto tempo deve passare prima che lo stesso giocatore possa essere salutato di nuovo."
-- %s is the default emotes' slash commands, as the client names them.
L["WAVE_EMOTES_RESET_DEFAULTS_DESCRIPTION"] = "Riporta l'elenco solo a %s."

-- Custom List
L["WAVE_TAB_CUSTOM"] = "Elenco personalizzato"
L["WAVE_CUSTOM_DESCRIPTION"] =
	"Giocatori che ricevono sempre la propria emote, anche prima di Amici e Gilde. Scegli Nessuna per non rivolgere mai un'emote a qualcuno."
-- One of these two follows WAVE_CUSTOM_DESCRIPTION: realm clients, then WoW Forever, which has no realms.
L["WAVE_CUSTOM_NAMES_REALM"] =
	"Nome-Reame corrisponde solo a quel reame; un nome da solo corrisponde a qualsiasi reame."
L["WAVE_CUSTOM_NAMES_FOREVER"] =
	"Un nome completo corrisponde a un solo personaggio; un nome proprio da solo corrisponde a tutti quelli che lo portano."
L["WAVE_CUSTOM_ENABLE"] = "Abilita l'elenco personalizzato"
L["WAVE_CUSTOM_ENABLE_DESCRIPTION"] = "Usa i nomi qui sotto prima di Amici e Gilde."
L["WAVE_CUSTOM_OFF_WARNING"] = "L'elenco personalizzato è disattivato, quindi nessuno qui sotto riceve la sua emote."
L["WAVE_CUSTOM_ADD"] = "Aggiungi giocatore"
L["WAVE_CUSTOM_ADD_DESCRIPTION"] = "Digita un nome o Nome-Reame, poi premi Invio. Separa più nomi con delle virgole."
L["WAVE_CUSTOM_ADD_DESCRIPTION_FOREVER"] =
	"Digita un nome completo o un nome proprio, poi premi Invio. Separa più nomi con delle virgole."
L["WAVE_CUSTOM_EMPTY"] = "Ancora nessun giocatore. Aggiungine uno qui sopra."
L["WAVE_CUSTOM_EMOTE_DESCRIPTION"] =
	"Imposta l'emote per questo giocatore, oppure Nessuna per non rivolgergli mai un'emote."
L["WAVE_CUSTOM_REMOVE"] = "Rimuove questo giocatore dall'elenco."

-- Friends
L["WAVE_TAB_FRIENDS"] = "Amici"
L["WAVE_FRIENDS_ENABLE"] = "Saluta gli amici"
L["WAVE_FRIENDS_ENABLE_DESCRIPTION"] = "Saluta i personaggi nella tua lista amici."
L["WAVE_BNET_ENABLE"] = "Includi gli amici Battle.net"
L["WAVE_BNET_ENABLE_DESCRIPTION"] = "Saluta anche i personaggi con cui giocano i tuoi amici Battle.net."
L["WAVE_FRIENDS_EMOTES_DESCRIPTION"] = "Seleziona le emote tra cui scegliere per gli amici; ne viene usata una a caso."

-- Guilds
L["WAVE_TAB_GUILDS"] = "Gilde"
L["WAVE_MY_GUILD_ENABLE"] = "Saluta la mia gilda"
L["WAVE_MY_GUILD_ENABLE_DESCRIPTION"] = "Saluta i membri della gilda di cui fai parte."
L["WAVE_GUILD_ADD"] = "Aggiungi gilda"
L["WAVE_GUILD_ADD_DESCRIPTION"] =
	"Digita il nome di una gilda, poi premi Invio. Separa più gilde con delle virgole. Maiuscole e minuscole non contano."
L["WAVE_GUILDS_EMPTY"] = "Ancora nessun'altra gilda. Aggiungine una qui sopra."
L["WAVE_GUILD_REMOVE"] = "Rimuove questa gilda dall'elenco."
L["WAVE_GUILDS_EMOTES_DESCRIPTION"] =
	"Seleziona le emote tra cui scegliere per i membri della gilda; ne viene usata una a caso."

--------------------------------------------------------------------------------
-- Options: Whisper Message Row
--------------------------------------------------------------------------------

-- The caption beside every whisper box, on Give Thanks, Good News and each Thank You Button; Give Thanks has several boxes, so its caption is plural.
L["WHISPER_MESSAGE"] = "Messaggio sussurrato"
L["WHISPER_MESSAGES"] = "Messaggi sussurrati"
L["WHISPER_RANDOM"] = "Ne viene scelto uno a caso; una casella vuota viene saltata."
-- Every Reset row's button, a whisper box's included.
L["OPTIONS_RESET"] = "Ripristina"
L["WHISPER_MESSAGE_RESET_DESCRIPTION"] = "Ripristina il testo predefinito del messaggio sussurrato."
-- Give Thanks' Reset, over its three message boxes.
L["WHISPER_MESSAGES_RESET_DESCRIPTION"] = "Ripristina il testo predefinito del primo messaggio e svuota gli altri due."
L["WHISPER_MESSAGES_RESET_CONFIRM"] =
	"Ripristinare tutti e tre i messaggi? Il primo torna al testo predefinito e gli altri due vengono svuotati."

-- The whisper composer around every editable whisper's box, on Give Thanks and Good News.
L["SEND_MESSAGES_IN"] = "Invia messaggi in"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"Imposta la lingua in cui TFTB scrive agli altri giocatori. Scegliendo un'altra lingua viene usato il suo testo predefinito, a meno che tu non abbia scritto il tuo."
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"Aggiunto a ogni messaggio inviato da TFTB, così gli altri giocatori capiscono che viene da un add-on."
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["WHISPER_TOKENS"] = "Segnaposto: %s il potenziamento, %s chi l'ha lanciato"
L["WHISPER_TOO_LONG"] = "Troppo lungo, quindi verrà inviato il testo predefinito."
L["WHISPER_TEST"] = "Invia una prova a me"
L["WHISPER_TEST_DESCRIPTION"] = "Ti sussurra l'esempio, così lo vedi esattamente come lo vedranno gli altri giocatori."

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

-- The words every feature's state and every switch show.
L["MENU_ON"] = "Attivo"
L["MENU_OFF"] = "Disattivo"
-- The Drive-By Buffs Window row while its close button has the window hidden.
L["MENU_CLOSED"] = "Chiusa"
L["MENU_TOGGLE"] = "Attiva/Disattiva"

-- %d is how many more buffs the list leaves out.
L["MENU_MORE"] = "Altri %d"

-- The button click that does what a menu row does, gray at the row's right.
L["MENU_CLICK_RIGHT"] = "Clic destro"

-- The menu's Options row.
L["MENU_OPTIONS"] = "Opzioni di TFTB"

-- Give Thanks: the switches, named without their Enable.
L["MENU_PRAISE_DELAY"] = "Ritardo del ringraziamento"
L["MENU_WHISPER"] = "Sussurro di ringraziamento"
L["MENU_PRINT"] = "Messaggi di testo"
L["MENU_SOUND"] = "Effetti sonori"
-- The heading over the Dispels & Cures switch: what else Give Thanks gives thanks for.
L["MENU_ALSO_THANKS"] = "Ringrazia anche per"

-- %d is how many emotes the Emotes List has checked.
L["MENU_CHECKED"] = "%d selezionate"
L["MENU_CHOOSE_EMOTES"] = "Scegli le emote"
L["MENU_RECENT"] = "Potenziamenti recenti"
L["MENU_RECENT_HELP"] = "Fai clic per ignorare questo potenziamento su questo personaggio."
L["MENU_RECENT_EMPTY"] = "Ancora nessun potenziamento da altri giocatori."
L["MENU_IGNORED_HELP"] = "Fai clic per smettere di ignorare questo potenziamento."
L["MENU_IGNORED_EMPTY"] = "Ancora nessun potenziamento ignorato."

-- %s is the buff's link.
L["MENU_IGNORED_PRINT"] = "%s aggiunto ai Potenziamenti ignorati."
L["MENU_UNIGNORED_PRINT"] = "%s rimosso dai Potenziamenti ignorati."

-- Wave to Friends.
L["MENU_WAVE_WHEN"] = "Quando salutare"
L["MENU_WHO_WAVES"] = "Chi salutare"
L["MENU_EDIT_CUSTOM"] = "Modifica elenco personalizzato"

--------------------------------------------------------------------------------
-- Defaults
--------------------------------------------------------------------------------

-- The Thank You Button whisper's default, in the client's own language; Give Thanks' and Good News' defaults live in Data/Message-Languages.lua.
L["DEFAULT_WHISPER"] = "Grazie, sei un mito! (="
