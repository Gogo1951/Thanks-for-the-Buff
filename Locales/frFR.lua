local L = LibStub("AceLocale-3.0"):NewLocale("TFTB", "frFR")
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
	"Version %s. Les paramètres (y compris l'option pour désactiver ce message) se trouvent dans Options > AddOns > Thanks for the Buff (TFTB). Vous aimez cet add-on ? Parlez-en à un ami, ajoutez-le à vos favoris sur CurseForge ou donnez-lui une Star sur GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Par précaution, l'interface des options ne peut pas être ouverte pendant le combat."

-- Buff print out: the player's name, then the buff they cast on you.
L["MESSAGE_BUFFED"] = "%s vous a amélioré avec %s !"
-- %s is the Drive-By Buffs macro's name.
L["MESSAGE_BUFFED_RETURN"] = 'Appuyez sur votre macro "%s" pour lui renvoyer une amélioration.'
-- Dispels & Cures print out: the player's name, then the spell they cleared your debuff with.
L["MESSAGE_CURED"] = "%s vous a guéri avec %s !"

-- Thank You Button
L["MESSAGE_SELECT_PLAYER"] = "Ciblez d'abord un joueur."
L["MESSAGE_CANT_THANK_SELF"] = "Vous ne pouvez pas vous remercier vous-même !"

--------------------------------------------------------------------------------
-- Text Fragments
--------------------------------------------------------------------------------

L["UNKNOWN_SPELL"] = "Sort inconnu"
L["SAMPLE_EXAMPLE"] = "Exemple"
-- The cooldown choice shared by Give Thanks and Wave to Friends.
L["ONCE_PER_SESSION"] = "Une fois par session"

--------------------------------------------------------------------------------
-- Options: Main Panel
--------------------------------------------------------------------------------

L["OPTIONS_WELCOME_TOGGLE"] = "Activer le message de bienvenue"
L["OPTIONS_WELCOME_DESCRIPTION"] = "Affiche un message que vous seul pouvez voir lorsque vous vous connectez."
L["OPTIONS_ENABLE_MINIMAP"] = "Activer le bouton de la minicarte"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] =
	"Affiche le bouton TFTB sur votre minicarte. Le survoler ouvre un menu avec tout ce que fait le bouton."
L["OPTIONS_DESCRIPTION"] =
	"Remerciez automatiquement d'une emote ou d'un chuchotement les joueurs qui vous améliorent, rendez-leur la pareille d'une seule touche, dites aux joueurs ce que vous venez de leur lancer, saluez de la main vos amis et membres de guilde, et remerciez qui vous ciblez d'un clic."
L["OPTIONS_FEATURES_HEADER"] = "Fonctionnalités"
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/tftb"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Ouvre l'interface des options de cet add-on."

-- Looking for Other Features?
L["OPTIONS_GOOD_TO_GO_HEADER"] = "Vous cherchez d'autres fonctionnalités ?"
L["OPTIONS_GOOD_TO_GO_DESCRIPTION"] =
	"Certaines fonctionnalités ont rejoint notre nouvel add-on, Good to Go. Retrouvez-le sur CurseForge ou Wago."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Aidez Thanks for the Buff (TFTB) à monter de niveau"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Cet add-on a été créé par des joueurs qui aiment ce jeu et veulent le rendre aussi amusant que possible pour tout le monde. Nous ne demanderons jamais de dons. La vraie satisfaction, c'est de savoir que notre travail rend le jeu un peu meilleur pour vous. Si c'est le cas, nous serions ravis de l'apprendre !"
L["OPTIONS_LEVEL_UP_WAYS"] = "Voici quelques façons de nous aider à toucher plus de joueurs."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Partagez vos commentaires : vous avez trouvé un bug ou vous avez une idée ? Dites-le-nous sur Discord. Vos retours nous aident à améliorer l'add-on, et les pull requests sont toujours les bienvenues."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Parlez-en à un ami : vous connaissez quelqu'un qui pourrait aimer cet add-on ? Parlez-lui-en. Le bouche-à-oreille aide davantage de joueurs à découvrir de super add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Ajoutez-le à vos favoris sur CurseForge : ouvrez le lien CurseForge ci-dessous, connectez-vous et cliquez sur l'étoile sous le bouton Download. Les favoris aident davantage de joueurs à découvrir l'add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Donnez une Star sur GitHub : ouvrez le lien GitHub ci-dessous, connectez-vous et cliquez sur Star en haut à droite. Les stars aident le projet à accéder à davantage d'outils de développement gratuits."
L["OPTIONS_LEVEL_UP_THANKS"] = "Merci d'avoir choisi Thanks for the Buff (TFTB) !"

L["OPTIONS_FEEDBACK"] = "Commentaires et assistance"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Liens de commentaires et d'assistance"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Pour copier un lien, cliquez dans son champ, puis appuyez sur Ctrl+A et Ctrl+C."
L["OPTIONS_VERSION"] = "Version %s"

--------------------------------------------------------------------------------
-- Options: Give Thanks
--------------------------------------------------------------------------------

L["TAB_GIVE_THANKS"] = "Remerciements"
L["GIVE_THANKS_ENABLE"] = "Activer les remerciements"
L["GIVE_THANKS_ENABLE_DESCRIPTION"] =
	"Active les remerciements pour les améliorations reçues de joueurs hors de votre groupe."
L["GIVE_THANKS_DESCRIPTION"] = "Remerciez les joueurs hors de votre groupe quand ils vous améliorent en monde ouvert."
-- Shown on the Emotes List and Ignored Buffs pages while Give Thanks is off.
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GIVE_THANKS_LIST_PAUSED"] =
	"La fonction %s est désactivée, cette liste n'est donc pas utilisée. Son interrupteur se trouve sur la page %s."

-- Thanks Limits
L["PRAISE_HEADER"] = "Limites de remerciements"
L["PRAISE_DESCRIPTION"] =
	"Ces réglages retiennent à la fois l'emote et le chuchotement, pour qu'une vague d'améliorations ne tourne jamais au spam."
-- The dropdown values carry the unit, so these labels do not repeat it.
L["GIVE_THANKS_OVERALL_COOLDOWN"] = "Délai entre deux remerciements"
L["GIVE_THANKS_OVERALL_COOLDOWN_DESCRIPTION"] =
	"Définit le délai entre une série de remerciements et la suivante, quel que soit le joueur qui vous a amélioré. Réglez sur Désactivé pour remercier chaque amélioration."
L["GIVE_THANKS_SOURCE_COOLDOWN"] = "Délai pour un même joueur"
L["GIVE_THANKS_SOURCE_COOLDOWN_DESCRIPTION"] =
	"Définit le délai entre deux remerciements adressés au même joueur. Réglez sur Désactivé pour remercier chaque amélioration."
L["GIVE_THANKS_MIN_DURATION"] = "Durée minimale de l'amélioration"
L["GIVE_THANKS_MIN_DURATION_DESCRIPTION"] =
	"Ignore les améliorations plus courtes que cette durée. Réglez sur Désactivé pour réagir à chaque amélioration."
L["PRAISE_DELAY_ENABLE"] = "Activer le délai de remerciement"
L["PRAISE_DELAY_DESCRIPTION"] =
	"Attend un instant avant le chuchotement et l'emote, afin que vos remerciements n'arrivent pas au même moment que l'amélioration. Les notifications ne sont pas affectées."
L["PRAISE_DELAY_LENGTH_DESCRIPTION"] = "Définit le temps d'attente avant l'envoi du chuchotement et de l'emote."

-- Emotes
L["GIVE_THANKS_EMOTES_DESCRIPTION"] = "La fonction Remerciements envoie au hasard l'une de vos emotes cochées."

-- Dispels & Cures
L["DISPELS_HEADER"] = "Dissipations et guérisons"
L["DISPELS_DESCRIPTION"] =
	"Remerciez les joueurs hors de votre groupe quand ils vous retirent un effet néfaste, comme pour une amélioration."
-- Follows DISPELS_DESCRIPTION on the one client where it only works out of combat.
L["DISPELS_OUT_OF_COMBAT"] = "Fonctionne uniquement hors combat."
L["DISPELS_ENABLE"] = "Activer Dissipations et guérisons"
L["DISPELS_ENABLE_DESCRIPTION"] =
	"Remercie un joueur hors de votre groupe qui dissipe ou guérit un effet néfaste sur vous."

-- Give Thanks Whisper
L["GIVE_THANKS_WHISPER_HEADER"] = "Chuchotement de remerciement"
L["GIVE_THANKS_WHISPER_ENABLE"] = "Activer le chuchotement de remerciement"
L["PRAISE_WHISPER_DESCRIPTION"] = "Chuchote un remerciement au joueur qui vous a amélioré."
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["PRAISE_WHISPER_MESSAGE_DESCRIPTION"] =
	"Définit ce que TFTB chuchote au joueur qui vous a amélioré. {spell} est remplacé par l'amélioration et {name} par son nom. Laissez vide pour n'envoyer aucun chuchotement."

-- Notifications
L["NOTIFICATIONS_HEADER"] = "Notifications"
L["NOTIFICATIONS_DESCRIPTION"] = "Ce que vous seul recevez. Un message texte, un son, ou les deux."
L["NOTIFICATIONS_PRINT_ENABLE"] = "Activer les messages texte"
L["NOTIFICATIONS_PRINT_DESCRIPTION"] =
	"Affiche un message que vous seul pouvez voir lorsque vous recevez une amélioration."
L["NOTIFICATIONS_SOUND_ENABLE"] = "Activer les effets sonores"
L["NOTIFICATIONS_SOUND_DESCRIPTION"] =
	"Joue un son lorsque vous recevez une amélioration. Vous êtes seul à l'entendre."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Joue ce son maintenant, que le son soit activé ou non."

--------------------------------------------------------------------------------
-- Options: Good News
--------------------------------------------------------------------------------

L["TAB_GOOD_NEWS"] = "Bonnes nouvelles"
L["GOOD_NEWS_ENABLE"] = "Activer les bonnes nouvelles"
L["GOOD_NEWS_ENABLE_DESCRIPTION"] = "Active un chuchotement qui indique aux joueurs ce que vous venez de leur lancer."
L["GOOD_NEWS_DESCRIPTION"] =
	"Faites savoir aux joueurs ce que vous venez de leur lancer et, pour les améliorations courtes, combien de temps cela dure, pour qu'ils en tirent le meilleur parti."
L["GOOD_NEWS_SCOPE"] = "Destinataires"
L["GOOD_NEWS_SCOPE_DESCRIPTION"] =
	"Définit qui reçoit un chuchotement Bonnes nouvelles. Toute personne sur qui vous lancez une technique suivie, ou seulement votre groupe ou votre raid."
L["GOOD_NEWS_SCOPE_ALWAYS"] = "Tout le monde"
L["GOOD_NEWS_SCOPE_GROUP"] = "Membres du groupe uniquement"
L["GOOD_NEWS_WHISPER_HEADER"] = "Chuchotement de bonne nouvelle"
L["GOOD_NEWS_WHISPER_DESCRIPTION"] =
	"Ce que reçoit le joueur sur qui vous lancez. Seules les techniques cochées dans Techniques suivies en envoient un."
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["GOOD_NEWS_MESSAGE_DESCRIPTION"] =
	"Définit ce que TFTB chuchote au joueur sur qui vous lancez. {spell} est remplacé par ce que vous avez lancé, avec sa durée quand elle est inférieure à une minute, et {name} par son nom. Laissez vide pour n'envoyer aucun chuchotement."
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["GOOD_NEWS_TOKENS"] = "Balises : %s ce que vous lancez, %s qui l'a reçu"

-- Tracked Abilities
L["TAB_GOOD_NEWS_ABILITIES"] = "Techniques suivies"
L["GOOD_NEWS_ABILITIES_DESCRIPTION"] =
	"Bonnes nouvelles chuchote au sujet des techniques cochées ici quand vous les lancez sur un autre joueur."
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GOOD_NEWS_ABILITIES_PAUSED"] =
	"La fonction %s est désactivée, rien n'est donc encore chuchoté. Son interrupteur se trouve sur la page %s."
-- The heading over the rows no class owns: scrolls, and abilities cast by a trinket's pet.
L["GOOD_NEWS_ITEMS"] = "Objets"

--------------------------------------------------------------------------------
-- Options: Emotes List
--------------------------------------------------------------------------------

L["TAB_EMOTES_LIST"] = "Liste des emotes"
L["EMOTES_GRID_DESCRIPTION"] =
	"Cochez les emotes parmi lesquelles la fonction Remerciements peut choisir quand un joueur hors de votre groupe vous améliore ; elle en utilise une au hasard. Les emotes sont différées tant que vous êtes en combat, en train d'incanter ou de pêcher."

--[[
    The emote checklist, shared by this panel and Wave to Friends' Friends and
    Guilds tabs. Its group keys are EMOTE_GROUP_ plus each Data.EMOTE_GROUPS
    entry, upper-cased.
]]
L["EMOTE_GROUP_COUNT"] = "%s (%d sur %d cochées)"
L["EMOTE_GROUP_TEXT"] = "Texte"
L["EMOTE_GROUP_TEXT_DESCRIPTION"] = "Affiche uniquement la ligne de l'emote."
L["EMOTE_GROUP_GESTURE"] = "Geste"
L["EMOTE_GROUP_GESTURE_DESCRIPTION"] = "Joue une courte animation."
L["EMOTE_GROUP_VOICE"] = "Voix"
L["EMOTE_GROUP_VOICE_DESCRIPTION"] = "Joue une réplique vocale."
L["EMOTE_GROUP_POSE"] = "Posture"
L["EMOTE_GROUP_POSE_DESCRIPTION"] = "Dure jusqu'à ce que vous bougiez."
L["EMOTES_RESET_DESCRIPTION"] = "Remet la liste sur les emotes par défaut."
L["EMOTES_RESET_CONFIRM"] = "Réinitialiser la liste des emotes aux valeurs par défaut ?"

--------------------------------------------------------------------------------
-- Options: Ignored Buffs
--------------------------------------------------------------------------------

L["TAB_IGNORED_BUFFS"] = "Améliorations ignorées"
L["IGNORED_BUFFS_DESCRIPTION"] =
	"Les améliorations de cette liste ne reçoivent jamais de remerciement, quel que soit le lanceur. Vous recevez toujours votre message texte et votre son."
L["IGNORED_BUFFS_ADD_RECENT"] = "Ignorer une amélioration récente"
L["IGNORED_BUFFS_ADD_RECENT_DESCRIPTION"] =
	"Ajoute une amélioration active sur vous en ce moment, ou une qu'un autre joueur vous a donnée depuis votre connexion."
-- The first %s is the buff's icon and name, the second the player who cast it.
L["IGNORED_BUFFS_RECENT_FROM"] = "%s, de %s"
L["IGNORED_BUFFS_ADD"] = "Ajouter une amélioration"
L["IGNORED_BUFFS_ADD_DESCRIPTION"] =
	"Saisissez un ID de sort, ou faites Maj + clic gauche sur le lien d'une amélioration pour l'insérer dans le champ, puis appuyez sur Entrée."
L["IGNORED_BUFFS_EMPTY"] = "Aucune amélioration ignorée pour l'instant. Ajoutez-en une ci-dessus."
L["IGNORED_BUFFS_REMOVE"] = "Retire cette amélioration de la liste."
L["IGNORED_BUFFS_NOT_FOUND"] = "Aucune amélioration trouvée pour %s."
L["IGNORED_BUFFS_ALL_CHARACTERS"] = "Tous les personnages"
L["IGNORED_BUFFS_PROMOTE_DESCRIPTION"] =
	"Déplace cette amélioration dans la liste Tous les personnages, pour qu'elle ne soit remerciée sur aucun personnage."

--------------------------------------------------------------------------------
-- Options: Thank You Button
--------------------------------------------------------------------------------

L["TAB_THANK_YOU_BUTTON"] = "Bouton de remerciement"
L["BUTTON_DESCRIPTION"] =
	"Chuchotez à votre cible et adressez-lui une emote d'une seule touche. La courtoisie, automatisée."
-- One heading per button, numbered; %d is the button's position in the list.
L["BUTTON_SECTION"] = "Bouton de remerciement %d"
L["BUTTON_EMOTE"] = "Emote"
L["BUTTON_EMOTE_DESCRIPTION"] =
	"Définit l'emote que ce bouton adresse à votre cible, ou Aucune pour ne faire aucune emote."
L["BUTTON_EMOTE_NONE"] = "Aucune"
-- Titles Thank You Button 1's emote checklist.
L["EMOTES_SELECT"] = "Choisir les emotes"
L["BUTTON_ICON"] = "Icône"
L["BUTTON_ICON_DESCRIPTION"] =
	"Définit l'icône que la macro de ce bouton affiche dans votre liste de macros et sur vos barres d'action."
-- The Icon dropdown's first choice, the macros' own icon; every other choice is a picture alone.
L["BUTTON_ICON_DEFAULT"] = "Par défaut"
--[[
    The toggle owns the macro in both directions, so the label is ENABLE rather
    than CREATE. Both strings carry the macro's name: with five buttons stacked,
    "which macro is this one?" should not need a hover.
]]
L["BUTTON_MACRO_ENABLE"] = 'Activer la macro "%s"'
L["BUTTON_MACRO_ENABLE_DESCRIPTION"] = "Crée une macro nommée %s et la supprime quand vous désactivez cette option."
L["BUTTON_PICKUP"] = "Prendre la macro"
L["BUTTON_PICKUP_DESCRIPTION"] =
	"Place la macro %s sur votre curseur pour que vous puissiez la déposer sur une barre d'action."
-- TRANSLATORS: keep {name} exactly as written; it is the token players type into the whisper.
L["BUTTON_WHISPER_DESCRIPTION"] =
	"Définit ce que ce bouton chuchote à votre cible. {name} devient son nom. Laissez vide pour n'envoyer aucun chuchotement."
-- TRANSLATORS: %s is the token {name}, drawn in blue.
L["BUTTON_TOKENS"] = "Balises : %s la personne que vous remerciez"

--------------------------------------------------------------------------------
-- Options: Drive-By Buffs
--------------------------------------------------------------------------------

L["TAB_RETURN_BUFF"] = "Améliorations au passage"
-- %s is the macro's name.
L["RETURN_BUFF_DESCRIPTION"] =
	"Améliorez les joueurs au passage. Chaque fois qu'un joueur hors de votre groupe vous améliore, la macro %s le cible, et une seule pression lui renvoie votre amélioration."
L["RETURN_BUFF_ENABLE"] = "Activer Améliorations au passage"
L["RETURN_BUFF_FEATURE_DESCRIPTION"] =
	"Active la macro et la fenêtre Améliorations au passage. La macro lance votre amélioration sur le dernier joueur hors de votre groupe qui vous a amélioré ; la fenêtre liste les joueurs qui l'ont fait. Désactiver cette option supprime la macro et ferme la fenêtre."
-- %s is the macro's name.
L["RETURN_BUFF_MENU_SUMMARY"] =
	'Une pression sur votre macro "%s" lance votre amélioration sur le dernier joueur hors de votre groupe qui vous a amélioré.'
-- %s is the player the macro casts on; %d their level.
L["RETURN_BUFF_MENU_AIMED"] = "Vise %s."
L["RETURN_BUFF_MENU_AIMED_LEVEL"] = "Vise %s (niveau %d)."
L["RETURN_BUFF_MENU_NOBODY"] = "Personne ne vous a amélioré dernièrement, elle lance donc sur votre cible."
-- The first %s is the player who buffed you, %d their level; the last %s is the buff the macro casts on them.
L["RETURN_BUFF_EXAMPLE"] = "%s vous a donné une amélioration en dernier, donc la macro lui lance %s."
L["RETURN_BUFF_EXAMPLE_LEVEL"] = "%s (niveau %d) vous a amélioré en dernier, donc la macro lui lance %s."
L["RETURN_BUFF_NONE"] = "Ce personnage ne connaît encore aucune amélioration à lancer sur d'autres joueurs."
-- %d is the account's macro limit; %s the macro's name.
L["RETURN_BUFF_NO_MACRO_ROOM"] =
	'Vos macros générales du compte sont pleines (%d). Supprimez-en une pour faire de la place à "%s".'
L["RETURN_BUFF_HELP"] =
	"Tant que personne ne vous a amélioré, la macro lance sur votre cible. Le jeu interdit aux add-ons de modifier les macros en combat. Une amélioration reçue en plein combat déplace donc la macro une fois le combat terminé."
L["RETURN_BUFF_RANK_HELP"] =
	"Elle lance le rang le plus élevé que le niveau de ce joueur permet. Si TFTB n'a pas pu voir son niveau, elle lance votre rang le plus élevé."
-- The Drive-By Buffs window: its section on the panel, its switch and settings, and its own lines.
L["RETURN_FAVOR_WINDOW_HEADER"] = "Fenêtre Améliorations au passage"
L["RETURN_FAVOR_WINDOW_ENABLE"] = "Afficher la fenêtre Améliorations au passage"
L["RETURN_FAVOR_WINDOW_ENABLE_DESCRIPTION"] =
	"Liste votre cible et les inconnus qui vous ont amélioré récemment, avec les améliorations que vous pouvez leur donner. Cliquez sur une icône pour la lancer sur eux ; faites un clic droit pour retirer un inconnu de la liste."
L["RETURN_FAVOR_RESET_POSITION"] = "Réinitialiser la position"
L["RETURN_FAVOR_RESET_POSITION_DESCRIPTION"] =
	"Replace les fenêtres Améliorations au passage et Obtenir Good to Go là où elles apparaissent au départ."
L["RETURN_FAVOR_SECONDS"] = "Durée dans la liste"
L["RETURN_FAVOR_SECONDS_DESCRIPTION"] =
	"Définit combien de temps un inconnu reste dans la liste après sa dernière amélioration."
L["RETURN_FAVOR_BUFFS"] = "Améliorations proposées"
L["RETURN_FAVOR_BUFFS_DESCRIPTION"] =
	"Définit lesquelles de vos améliorations la macro et la fenêtre proposent. Chaque joueur ne reçoit que celles adaptées à sa classe et à son niveau. Chaque personnage a sa propre liste."
L["RETURN_FAVOR_GOOD_TO_GO"] =
	"La Corvée d'améliorations de Good to Go liste ces joueurs, donc cette fenêtre reste masquée."
L["RETURN_FAVOR_CLOSED"] =
	"Vous avez fermé la fenêtre. Elle revient à votre prochaine connexion, ou quand vous désactivez puis réactivez cette option."
-- The window's and the mini-map menu's row that puts the macro on the cursor for an action bar, and its switch.
L["RETURN_FAVOR_MACRO_ROW"] = 'Placer "Améliorations au passage" sur vos barres'
L["RETURN_FAVOR_MACRO_REMINDER"] = "Afficher le rappel de macro"
L["RETURN_FAVOR_MACRO_REMINDER_DESCRIPTION"] =
	"Affiche dans la fenêtre et le menu de la minicarte une ligne pour placer la macro sur vos barres d'action, jusqu'à ce qu'elle y soit."
L["RETURN_FAVOR_OPTIONS"] = "Options"
-- An icon's tooltip: CAST is its Click, %s who the cast lands on; TAKE_OFF is its Right-Click; CLICK is the gray hint beside CAST.
L["RETURN_FAVOR_TOOLTIP_CAST"] = "Lancer sur %s"
L["RETURN_FAVOR_TOOLTIP_TAKE_OFF"] = "Retirer de la liste"
L["RETURN_FAVOR_CLICK"] = "Clic"
-- The mini-map menu's switch for the window, under Drive-By Buffs.
L["RETURN_FAVOR_MENU_WINDOW"] = "Fenêtre"
-- The mini-map menu's last line under Drive-By Buffs, and the title of the window it opens.
L["GET_GOOD_TO_GO"] = "Obtenir Good to Go"
L["GET_GOOD_TO_GO_ABOUT"] =
	"Améliorations au passage est une version allégée de la Corvée d'améliorations de Good to Go."
L["GET_GOOD_TO_GO_MORE"] =
	"Envie d'être prêt pour le raid avec moins de préparation ? Good to Go garde vos sacs approvisionnés, repère les améliorations manquantes et tient à jour vos macros de consommables et de sorts."
-- Sits right above the box holding Good to Go's CurseForge link.
L["GET_GOOD_TO_GO_LINK"] = "Obtenez l'add-on complet sur CurseForge."
-- %s is the copy keys, Ctrl+C or Cmd+C.
L["GET_GOOD_TO_GO_COPY"] = "Appuyez sur %s pour copier le lien."

--------------------------------------------------------------------------------
-- Options: Wave to Friends
--------------------------------------------------------------------------------

L["TAB_WAVE_TO_FRIENDS"] = "Salut aux amis"
L["WAVE_ENABLE"] = "Activer le salut aux amis"
L["WAVE_ENABLE_DESCRIPTION"] =
	"Active une emote pour vos amis et membres de guilde quand vous les survolez avec la souris."
L["WAVE_DESCRIPTION"] =
	"Saluez vos amis et membres de guilde d'une emote quand vous les survolez avec la souris en parcourant le monde."
L["WAVE_RULES"] =
	"Jamais votre groupe ou votre raid, et jamais quand vous êtes en combat, en train d'incanter ou de pêcher."
L["WAVE_RESTING_ENABLE"] = "Seulement en ville"
L["WAVE_RESTING_ENABLE_DESCRIPTION"] = "Ne salue que lorsque vous êtes au repos, dans une ville ou une auberge."
L["WAVE_COOLDOWN"] = "Délai pour un même joueur"
L["WAVE_COOLDOWN_DESCRIPTION"] = "Définit le délai avant que le même joueur puisse être salué à nouveau."
-- %s is the default emotes' slash commands, as the client names them.
L["WAVE_EMOTES_RESET_DEFAULTS_DESCRIPTION"] = "Remet la liste sur %s uniquement."

-- Custom List
L["WAVE_TAB_CUSTOM"] = "Liste personnalisée"
L["WAVE_CUSTOM_DESCRIPTION"] =
	"Les joueurs qui reçoivent toujours leur propre emote, même avant Amis et Guildes. Choisissez Aucune pour ne jamais adresser d'emote à quelqu'un."
-- One of these two follows WAVE_CUSTOM_DESCRIPTION: realm clients, then WoW Forever, which has no realms.
L["WAVE_CUSTOM_NAMES_REALM"] =
	"Nom-Royaume ne correspond qu'à ce royaume ; un nom seul correspond à n'importe quel royaume."
L["WAVE_CUSTOM_NAMES_FOREVER"] =
	"Un nom complet correspond à un seul personnage ; un prénom seul correspond à tous ceux qui le portent."
L["WAVE_CUSTOM_ENABLE"] = "Activer la liste personnalisée"
L["WAVE_CUSTOM_ENABLE_DESCRIPTION"] = "Utilise les noms ci-dessous avant Amis et Guildes."
L["WAVE_CUSTOM_OFF_WARNING"] =
	"La liste personnalisée est désactivée, donc personne ci-dessous ne reçoit son emote."
L["WAVE_CUSTOM_ADD"] = "Ajouter un joueur"
L["WAVE_CUSTOM_ADD_DESCRIPTION"] =
	"Saisissez un nom ou Nom-Royaume, puis appuyez sur Entrée. Séparez plusieurs noms par des virgules."
L["WAVE_CUSTOM_ADD_DESCRIPTION_FOREVER"] =
	"Saisissez un nom complet ou un prénom, puis appuyez sur Entrée. Séparez plusieurs noms par des virgules."
L["WAVE_CUSTOM_EMPTY"] = "Aucun joueur pour l'instant. Ajoutez-en un ci-dessus."
L["WAVE_CUSTOM_EMOTE_DESCRIPTION"] = "Définit l'emote pour ce joueur, ou Aucune pour ne jamais lui adresser d'emote."
L["WAVE_CUSTOM_REMOVE"] = "Retire ce joueur de la liste."

-- Friends
L["WAVE_TAB_FRIENDS"] = "Amis"
L["WAVE_FRIENDS_ENABLE"] = "Saluer les amis"
L["WAVE_FRIENDS_ENABLE_DESCRIPTION"] = "Salue les personnages de votre liste d'amis."
L["WAVE_BNET_ENABLE"] = "Inclure les amis Battle.net"
L["WAVE_BNET_ENABLE_DESCRIPTION"] = "Salue aussi les personnages que jouent vos amis Battle.net."
L["WAVE_FRIENDS_EMOTES_DESCRIPTION"] =
	"Cochez les emotes parmi lesquelles choisir pour vos amis ; une est utilisée au hasard."

-- Guilds
L["WAVE_TAB_GUILDS"] = "Guildes"
L["WAVE_MY_GUILD_ENABLE"] = "Saluer ma guilde"
L["WAVE_MY_GUILD_ENABLE_DESCRIPTION"] = "Salue les membres de la guilde dont vous faites partie."
L["WAVE_GUILD_ADD"] = "Ajouter une guilde"
L["WAVE_GUILD_ADD_DESCRIPTION"] =
	"Saisissez le nom d'une guilde, puis appuyez sur Entrée. Séparez plusieurs guildes par des virgules. Les majuscules n'ont pas d'importance."
L["WAVE_GUILDS_EMPTY"] = "Aucune autre guilde pour l'instant. Ajoutez-en une ci-dessus."
L["WAVE_GUILD_REMOVE"] = "Retire cette guilde de la liste."
L["WAVE_GUILDS_EMOTES_DESCRIPTION"] =
	"Cochez les emotes parmi lesquelles choisir pour les membres de guilde ; une est utilisée au hasard."

--------------------------------------------------------------------------------
-- Options: Whisper Message Row
--------------------------------------------------------------------------------

-- The caption beside every whisper box, on Give Thanks, Good News and each Thank You Button; Give Thanks has several boxes, so its caption is plural.
L["WHISPER_MESSAGE"] = "Message chuchoté"
L["WHISPER_MESSAGES"] = "Messages chuchotés"
L["WHISPER_RANDOM"] = "L'un d'eux est choisi au hasard ; une case vide est ignorée."
-- Every Reset row's button, a whisper box's included.
L["OPTIONS_RESET"] = "Réinitialiser"
L["WHISPER_MESSAGE_RESET_DESCRIPTION"] = "Rétablit le texte par défaut du message chuchoté."
-- Give Thanks' Reset, over its three message boxes.
L["WHISPER_MESSAGES_RESET_DESCRIPTION"] = "Rétablit le texte par défaut du premier message et vide les deux autres."
L["WHISPER_MESSAGES_RESET_CONFIRM"] =
	"Réinitialiser les trois messages ? Le premier reprend le texte par défaut et les deux autres sont vidés."

-- The whisper composer around every editable whisper's box, on Give Thanks and Good News.
L["SEND_MESSAGES_IN"] = "Envoyer les messages en"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"Définit la langue dans laquelle TFTB écrit aux autres joueurs. Choisir une autre langue utilise son texte par défaut, sauf si vous avez écrit le vôtre."
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"Ajouté à chaque message envoyé par TFTB, pour que les autres joueurs sachent qu'il vient d'un add-on."
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["WHISPER_TOKENS"] = "Balises : %s l'amélioration, %s qui l'a lancée"
L["WHISPER_TOO_LONG"] = "Trop long, le texte par défaut sera donc envoyé à la place."
L["WHISPER_TEST"] = "M'envoyer un test"
L["WHISPER_TEST_DESCRIPTION"] =
	"Vous chuchote l'exemple, pour que vous le voyiez exactement comme les autres joueurs le verront."

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

-- The words every feature's state and every switch show.
L["MENU_ON"] = "Activé"
L["MENU_OFF"] = "Désactivé"
-- The Drive-By Buffs Window row while its close button has the window hidden.
L["MENU_CLOSED"] = "Fermée"
L["MENU_TOGGLE"] = "Basculer"

-- %d is how many more buffs the list leaves out.
L["MENU_MORE"] = "%d autres"

-- The button click that does what a menu row does, gray at the row's right.
L["MENU_CLICK_RIGHT"] = "Clic droit"

-- The menu's Options row.
L["MENU_OPTIONS"] = "Options de TFTB"

-- Give Thanks: the switches, named without their Enable.
L["MENU_PRAISE_DELAY"] = "Délai de remerciement"
L["MENU_WHISPER"] = "Chuchotement de remerciement"
L["MENU_PRINT"] = "Messages texte"
L["MENU_SOUND"] = "Effets sonores"
-- The heading over the Dispels & Cures switch: what else Give Thanks gives thanks for.
L["MENU_ALSO_THANKS"] = "Remercie aussi pour"

-- %d is how many emotes the Emotes List has checked.
L["MENU_CHECKED"] = "%d cochées"
L["MENU_CHOOSE_EMOTES"] = "Choisir les emotes"
L["MENU_RECENT"] = "Améliorations récentes"
L["MENU_RECENT_HELP"] = "Cliquez pour ignorer cette amélioration sur ce personnage."
L["MENU_RECENT_EMPTY"] = "Aucune amélioration d'autres joueurs pour l'instant."
L["MENU_IGNORED_HELP"] = "Cliquez pour ne plus ignorer cette amélioration."
L["MENU_IGNORED_EMPTY"] = "Aucune amélioration ignorée pour l'instant."

-- %s is the buff's link.
L["MENU_IGNORED_PRINT"] = "%s ajoutée aux Améliorations ignorées."
L["MENU_UNIGNORED_PRINT"] = "%s retirée des Améliorations ignorées."

-- Wave to Friends.
L["MENU_WAVE_WHEN"] = "Quand saluer"
L["MENU_WHO_WAVES"] = "Qui saluer"
L["MENU_EDIT_CUSTOM"] = "Modifier la liste personnalisée"

--------------------------------------------------------------------------------
-- Defaults
--------------------------------------------------------------------------------

-- The Thank You Button whisper's default, in the client's own language; Give Thanks' and Good News' defaults live in Data/Message-Languages.lua.
L["DEFAULT_WHISPER"] = "Merci, t'es au top ! (="
