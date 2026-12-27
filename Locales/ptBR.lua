local L = LibStub("AceLocale-3.0"):NewLocale("TFTB", "ptBR")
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
	"Versão %s. As configurações (incluindo a opção de desativar esta mensagem) ficam em Opções > AddOns > Thanks for the Buff (TFTB). Gostando deste add-on? Conte a um amigo, favorite-o no CurseForge ou dê uma Star no GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Por precaução, a interface de opções não pode ser aberta durante o combate."

-- Buff print out: the player's name, then the buff they cast on you.
L["MESSAGE_BUFFED"] = "%s buffou você com %s!"
-- %s is the Drive-By Buffs macro's name.
L["MESSAGE_BUFFED_RETURN"] = 'Aperte sua macro "%s" para retribuir o buff.'
-- Dispels & Cures print out: the player's name, then the spell they cleared your debuff with.
L["MESSAGE_CURED"] = "%s curou você com %s!"

-- Thank You Button
L["MESSAGE_SELECT_PLAYER"] = "Primeiro, selecione um jogador como alvo."
L["MESSAGE_CANT_THANK_SELF"] = "Você não pode agradecer a si mesmo!"

--------------------------------------------------------------------------------
-- Text Fragments
--------------------------------------------------------------------------------

L["UNKNOWN_SPELL"] = "Feitiço desconhecido"
L["SAMPLE_EXAMPLE"] = "Exemplo"
-- The cooldown choice shared by Give Thanks and Wave to Friends.
L["ONCE_PER_SESSION"] = "Uma vez por sessão"

--------------------------------------------------------------------------------
-- Options: Main Panel
--------------------------------------------------------------------------------

L["OPTIONS_WELCOME_TOGGLE"] = "Habilitar mensagem de boas-vindas"
L["OPTIONS_WELCOME_DESCRIPTION"] = "Exibe uma mensagem que só você vê quando entra no jogo."
L["OPTIONS_ENABLE_MINIMAP"] = "Habilitar botão do minimapa"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] =
	"Mostra o botão do TFTB no seu minimapa. Passar o mouse sobre ele abre um menu com tudo o que o botão faz."
L["OPTIONS_DESCRIPTION"] =
	"Agradeça automaticamente com uma expressão ou um sussurro aos jogadores que derem um buff em você, devolva o buff com uma só tecla, conte aos jogadores o que você acabou de lançar neles, acene para amigos e colegas de guilda, e agradeça a quem estiver no seu alvo com um clique."
L["OPTIONS_FEATURES_HEADER"] = "Recursos"
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/tftb"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Abre a interface de opções deste add-on."

-- Looking for Other Features?
L["OPTIONS_GOOD_TO_GO_HEADER"] = "Procurando outros recursos?"
L["OPTIONS_GOOD_TO_GO_DESCRIPTION"] =
	"Alguns recursos foram para o nosso novo add-on, Good to Go. Encontre-o no CurseForge ou no Wago."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Ajude o Thanks for the Buff (TFTB) a subir de nível"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Este add-on foi criado por jogadores que amam este jogo e querem deixá-lo o mais divertido possível para todos. Nunca pediremos doações. A verdadeira satisfação vem de saber que o nosso trabalho deixa o jogo um pouco melhor para você. Se for o caso, adoraríamos saber!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Veja algumas formas de nos ajudar a alcançar mais jogadores."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Compartilhe feedback: encontrou um bug ou tem uma ideia? Conte para nós no Discord. Seu feedback nos ajuda a melhorar o add-on, e pull requests são sempre bem-vindos."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Conte a um amigo: conhece alguém que pode gostar deste add-on? Fale dele para essa pessoa. O boca a boca ajuda mais jogadores a descobrir ótimos add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Favorite no CurseForge: abra o link do CurseForge abaixo, entre na sua conta e clique na estrela embaixo do botão Download. Os favoritos ajudam mais jogadores a descobrir o add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Dê uma Star no GitHub: abra o link do GitHub abaixo, entre na sua conta e clique em Star no canto superior direito. As stars ajudam o projeto a se qualificar para mais ferramentas de desenvolvimento gratuitas."
L["OPTIONS_LEVEL_UP_THANKS"] = "Obrigado por escolher o Thanks for the Buff (TFTB)!"

L["OPTIONS_FEEDBACK"] = "Feedback e suporte"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Links de feedback e suporte"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Para copiar um link, clique na caixa dele e pressione Ctrl+A e Ctrl+C."
L["OPTIONS_VERSION"] = "Versão %s"

--------------------------------------------------------------------------------
-- Options: Give Thanks
--------------------------------------------------------------------------------

L["TAB_GIVE_THANKS"] = "Agradecimentos"
L["GIVE_THANKS_ENABLE"] = "Habilitar agradecimentos"
L["GIVE_THANKS_ENABLE_DESCRIPTION"] = "Ativa os agradecimentos por buffs de jogadores de fora do seu grupo."
L["GIVE_THANKS_DESCRIPTION"] =
	"Agradeça aos jogadores de fora do seu grupo quando eles buffarem você no mundo aberto."
-- Shown on the Emotes List and Ignored Buffs pages while Give Thanks is off.
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GIVE_THANKS_LIST_PAUSED"] =
	"O recurso %s está desativado, então esta lista não é usada. A opção para ativá-lo fica na página %s."

-- Thanks Limits
L["PRAISE_HEADER"] = "Limites de agradecimento"
L["PRAISE_DESCRIPTION"] =
	"Estas opções seguram tanto a expressão quanto o sussurro, para que uma onda de buffs nunca vire spam."
-- The dropdown values carry the unit, so these labels do not repeat it.
L["GIVE_THANKS_OVERALL_COOLDOWN"] = "Recarga dos agradecimentos"
L["GIVE_THANKS_OVERALL_COOLDOWN_DESCRIPTION"] =
	"Define o intervalo entre uma rodada de agradecimentos e a próxima, não importa quem buffou você. Defina como Desligado para agradecer todos os buffs."
L["GIVE_THANKS_SOURCE_COOLDOWN"] = "Recarga para o mesmo jogador"
L["GIVE_THANKS_SOURCE_COOLDOWN_DESCRIPTION"] =
	"Define o intervalo entre agradecimentos dirigidos ao mesmo jogador. Defina como Desligado para agradecer todos os buffs."
L["GIVE_THANKS_MIN_DURATION"] = "Duração mínima do buff"
L["GIVE_THANKS_MIN_DURATION_DESCRIPTION"] =
	"Ignora buffs com duração menor que este valor. Defina como Desligado para reagir a todos os buffs."
L["PRAISE_DELAY_ENABLE"] = "Habilitar atraso do agradecimento"
L["PRAISE_DELAY_DESCRIPTION"] =
	"Espera um momento antes do sussurro e da expressão, para que seu agradecimento não chegue no mesmo instante que o buff. As notificações não são afetadas."
L["PRAISE_DELAY_LENGTH_DESCRIPTION"] = "Define quanto tempo esperar antes de enviar o sussurro e a expressão."

-- Emotes
L["GIVE_THANKS_EMOTES_DESCRIPTION"] = "A função Agradecimentos envia uma das suas expressões marcadas ao acaso."

-- Dispels & Cures
L["DISPELS_HEADER"] = "Dissipações e curas"
L["DISPELS_DESCRIPTION"] =
	"Agradeça aos jogadores fora do seu grupo quando eles removerem um efeito negativo de você, como com um buff."
-- Follows DISPELS_DESCRIPTION on the one client where it only works out of combat.
L["DISPELS_OUT_OF_COMBAT"] = "Só funciona fora de combate."
L["DISPELS_ENABLE"] = "Habilitar Dissipações e curas"
L["DISPELS_ENABLE_DESCRIPTION"] =
	"Agradece a um jogador fora do seu grupo que dissipa ou cura um efeito negativo em você."

-- Give Thanks Whisper
L["GIVE_THANKS_WHISPER_HEADER"] = "Sussurro de agradecimento"
L["GIVE_THANKS_WHISPER_ENABLE"] = "Habilitar sussurro de agradecimento"
L["PRAISE_WHISPER_DESCRIPTION"] = "Sussurra um agradecimento ao jogador que buffou você."
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["PRAISE_WHISPER_MESSAGE_DESCRIPTION"] =
	"Define o que o TFTB sussurra para o jogador que buffou você. {spell} vira o buff e {name} o nome dele. Deixe em branco para não enviar sussurro."

-- Notifications
L["NOTIFICATIONS_HEADER"] = "Notificações"
L["NOTIFICATIONS_DESCRIPTION"] = "O que só você recebe. Um aviso de texto, um som ou ambos."
L["NOTIFICATIONS_PRINT_ENABLE"] = "Habilitar avisos de texto"
L["NOTIFICATIONS_PRINT_DESCRIPTION"] = "Exibe uma mensagem que só você vê quando recebe um buff."
L["NOTIFICATIONS_SOUND_ENABLE"] = "Habilitar efeitos sonoros"
L["NOTIFICATIONS_SOUND_DESCRIPTION"] = "Toca um som quando você recebe um buff. Só você ouve."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Toca este som agora, esteja o som ativado ou não."

--------------------------------------------------------------------------------
-- Options: Good News
--------------------------------------------------------------------------------

L["TAB_GOOD_NEWS"] = "Boas notícias"
L["GOOD_NEWS_ENABLE"] = "Habilitar boas notícias"
L["GOOD_NEWS_ENABLE_DESCRIPTION"] = "Ativa um sussurro que conta aos jogadores o que você acabou de lançar neles."
L["GOOD_NEWS_DESCRIPTION"] =
	"Avise os jogadores do que você acabou de lançar neles e, nos buffs curtos, de quanto tempo dura, para que aproveitem ao máximo."
L["GOOD_NEWS_SCOPE"] = "Quem recebe"
L["GOOD_NEWS_SCOPE_DESCRIPTION"] =
	"Define quem recebe um sussurro de Boas notícias. Qualquer um em quem você lançar uma habilidade monitorada, ou só o seu grupo ou raide."
L["GOOD_NEWS_SCOPE_ALWAYS"] = "Qualquer um"
L["GOOD_NEWS_SCOPE_GROUP"] = "Apenas membros do grupo"
L["GOOD_NEWS_WHISPER_HEADER"] = "Sussurro de boas notícias"
L["GOOD_NEWS_WHISPER_DESCRIPTION"] =
	"O que recebe o jogador em quem você lança. Só as habilidades marcadas em Habilidades monitoradas enviam um."
-- TRANSLATORS: keep {spell} and {name} exactly as written; they are the tokens players type into the whisper.
L["GOOD_NEWS_MESSAGE_DESCRIPTION"] =
	"Define o que o TFTB sussurra para o jogador em quem você lança. {spell} vira o que você lançou, mais quanto tempo dura quando for menos de um minuto, e {name} o nome dele. Deixe em branco para não enviar sussurro."
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["GOOD_NEWS_TOKENS"] = "Marcadores: %s o que você lançou, %s quem recebeu"

-- Tracked Abilities
L["TAB_GOOD_NEWS_ABILITIES"] = "Habilidades monitoradas"
L["GOOD_NEWS_ABILITIES_DESCRIPTION"] =
	"Boas notícias sussurra sobre as habilidades marcadas aqui quando você as lança em outro jogador."
-- The first %s is the feature's name, shown in gold; the second is the page that holds its switch.
L["GOOD_NEWS_ABILITIES_PAUSED"] =
	"O recurso %s está desativado, então nada é sussurrado ainda. A opção para ativá-lo fica na página %s."
-- The heading over the rows no class owns: scrolls, and abilities cast by a trinket's pet.
L["GOOD_NEWS_ITEMS"] = "Itens"

--------------------------------------------------------------------------------
-- Options: Emotes List
--------------------------------------------------------------------------------

L["TAB_EMOTES_LIST"] = "Lista de expressões"
L["EMOTES_GRID_DESCRIPTION"] =
	"Marque as expressões que a função Agradecimentos pode escolher quando um jogador de fora do seu grupo buffa você; ela usa uma ao acaso. As expressões ficam retidas enquanto você está em combate, conjurando ou pescando."

--[[
    The emote checklist, shared by this panel and Wave to Friends' Friends and
    Guilds tabs. Its group keys are EMOTE_GROUP_ plus each Data.EMOTE_GROUPS
    entry, upper-cased.
]]
L["EMOTE_GROUP_COUNT"] = "%s (%d de %d marcadas)"
L["EMOTE_GROUP_TEXT"] = "Texto"
L["EMOTE_GROUP_TEXT_DESCRIPTION"] = "Mostra só a linha da expressão."
L["EMOTE_GROUP_GESTURE"] = "Gesto"
L["EMOTE_GROUP_GESTURE_DESCRIPTION"] = "Toca uma animação curta."
L["EMOTE_GROUP_VOICE"] = "Voz"
L["EMOTE_GROUP_VOICE_DESCRIPTION"] = "Toca uma fala."
L["EMOTE_GROUP_POSE"] = "Postura"
L["EMOTE_GROUP_POSE_DESCRIPTION"] = "Dura até você se mover."
L["EMOTES_RESET_DESCRIPTION"] = "Volta a lista às expressões padrão."
L["EMOTES_RESET_CONFIRM"] = "Redefinir a lista de expressões para o padrão?"

--------------------------------------------------------------------------------
-- Options: Ignored Buffs
--------------------------------------------------------------------------------

L["TAB_IGNORED_BUFFS"] = "Buffs ignorados"
L["IGNORED_BUFFS_DESCRIPTION"] =
	"Os buffs desta lista nunca recebem agradecimento, não importa quem os lance. Você continua recebendo seu aviso de texto e seu som."
L["IGNORED_BUFFS_ADD_RECENT"] = "Ignorar buff recente"
L["IGNORED_BUFFS_ADD_RECENT_DESCRIPTION"] =
	"Adiciona um buff que está em você agora, ou um que outro jogador te deu desde que você entrou no jogo."
-- The first %s is the buff's icon and name, the second the player who cast it.
L["IGNORED_BUFFS_RECENT_FROM"] = "%s, de %s"
L["IGNORED_BUFFS_ADD"] = "Adicionar buff"
L["IGNORED_BUFFS_ADD_DESCRIPTION"] =
	"Digite um ID de feitiço, ou use Shift + clique esquerdo no link de um buff para colocá-lo na caixa, e depois pressione Enter."
L["IGNORED_BUFFS_EMPTY"] = "Nenhum buff ignorado ainda. Adicione um acima."
L["IGNORED_BUFFS_REMOVE"] = "Remove este buff da lista."
L["IGNORED_BUFFS_NOT_FOUND"] = "Nenhum buff encontrado para %s."
L["IGNORED_BUFFS_ALL_CHARACTERS"] = "Todos os personagens"
L["IGNORED_BUFFS_PROMOTE_DESCRIPTION"] =
	"Move este buff para a lista Todos os personagens, para que não seja agradecido em nenhum personagem."

--------------------------------------------------------------------------------
-- Options: Thank You Button
--------------------------------------------------------------------------------

L["TAB_THANK_YOU_BUTTON"] = "Botão de agradecimento"
L["BUTTON_DESCRIPTION"] =
	"Sussurre e faça uma expressão para o seu alvo com uma única tecla. Gentileza, automatizada."
-- One heading per button, numbered; %d is the button's position in the list.
L["BUTTON_SECTION"] = "Botão de agradecimento %d"
L["BUTTON_EMOTE"] = "Expressão"
L["BUTTON_EMOTE_DESCRIPTION"] =
	"Define a expressão que este botão faz para o seu alvo, ou Nenhuma para não fazer expressão."
L["BUTTON_EMOTE_NONE"] = "Nenhuma"
-- Titles Thank You Button 1's emote checklist.
L["EMOTES_SELECT"] = "Escolher expressões"
L["BUTTON_ICON"] = "Ícone"
L["BUTTON_ICON_DESCRIPTION"] =
	"Define o ícone que a macro deste botão mostra na sua lista de macros e nas suas barras de ação."
-- The Icon dropdown's first choice, the macros' own icon; every other choice is a picture alone.
L["BUTTON_ICON_DEFAULT"] = "Padrão"
--[[
    The toggle owns the macro in both directions, so the label is ENABLE rather
    than CREATE. Both strings carry the macro's name: with five buttons stacked,
    "which macro is this one?" should not need a hover.
]]
L["BUTTON_MACRO_ENABLE"] = 'Habilitar a macro "%s"'
L["BUTTON_MACRO_ENABLE_DESCRIPTION"] = "Cria uma macro chamada %s e a apaga quando você desativa esta opção."
L["BUTTON_PICKUP"] = "Pegar macro"
L["BUTTON_PICKUP_DESCRIPTION"] = "Coloca a macro %s no seu cursor para você soltá-la em uma barra de ação."
-- TRANSLATORS: keep {name} exactly as written; it is the token players type into the whisper.
L["BUTTON_WHISPER_DESCRIPTION"] =
	"Define o que este botão sussurra para o seu alvo. {name} vira o nome dele. Deixe em branco para não enviar sussurro."
-- TRANSLATORS: %s is the token {name}, drawn in blue.
L["BUTTON_TOKENS"] = "Marcadores: %s quem você está agradecendo"

--------------------------------------------------------------------------------
-- Options: Drive-By Buffs
--------------------------------------------------------------------------------

L["TAB_RETURN_BUFF"] = "Buffs de passagem"
-- %s is the macro's name.
L["RETURN_BUFF_DESCRIPTION"] =
	"Dê buffs em outros jogadores ao passar por eles. Sempre que um jogador fora do seu grupo te dá um buff, a macro %s mira nele, então um toque lança seu buff de volta nele."
L["RETURN_BUFF_ENABLE"] = "Habilitar Buffs de passagem"
L["RETURN_BUFF_FEATURE_DESCRIPTION"] =
	"Ativa a macro e a janela Buffs de passagem. A macro lança seu buff no último jogador fora do seu grupo que te deu buff; a janela lista os jogadores que fizeram isso. Desativar esta opção apaga a macro e fecha a janela."
-- %s is the macro's name.
L["RETURN_BUFF_MENU_SUMMARY"] =
	'Um toque na sua macro "%s" lança seu buff no último jogador fora do seu grupo que buffou você.'
-- %s is the player the macro casts on; %d their level.
L["RETURN_BUFF_MENU_AIMED"] = "Mirando em %s."
L["RETURN_BUFF_MENU_AIMED_LEVEL"] = "Mirando em %s (nível %d)."
L["RETURN_BUFF_MENU_NOBODY"] = "Ninguém buffou você ultimamente, então ela lança no seu alvo."
-- The first %s is the player who buffed you, %d their level; the last %s is the buff the macro casts on them.
L["RETURN_BUFF_EXAMPLE"] = "%s foi quem te deu buff por último, então a macro lança %s nele."
L["RETURN_BUFF_EXAMPLE_LEVEL"] = "%s (nível %d) foi quem te deu buff por último, então a macro lança %s nele."
L["RETURN_BUFF_NONE"] = "Este personagem ainda não conhece nenhum buff que possa lançar em outros jogadores."
-- %d is the account's macro limit; %s the macro's name.
L["RETURN_BUFF_NO_MACRO_ROOM"] =
	'Suas macros gerais da conta estão cheias (%d). Apague uma para abrir espaço para "%s".'
L["RETURN_BUFF_HELP"] =
	"Até alguém te dar um buff, a macro lança no seu alvo. O jogo não deixa add-ons mudarem macros em combate, então um buff recebido no meio da luta move a macro quando o combate termina."
L["RETURN_BUFF_RANK_HELP"] =
	"Lança o maior grau que o nível desse jogador aceita. Se o TFTB não conseguiu ver o nível dele, lança o seu maior grau."
-- The Drive-By Buffs window: its section on the panel, its switch and settings, and its own lines.
L["RETURN_FAVOR_WINDOW_HEADER"] = "Janela Buffs de passagem"
L["RETURN_FAVOR_WINDOW_ENABLE"] = "Mostrar janela Buffs de passagem"
L["RETURN_FAVOR_WINDOW_ENABLE_DESCRIPTION"] =
	"Lista seu alvo e os estranhos que buffaram você recentemente, com os buffs que você pode dar a eles. Clique em um ícone para lançá-lo neles; clique com o botão direito para tirar um estranho da lista."
L["RETURN_FAVOR_RESET_POSITION"] = "Redefinir posição"
L["RETURN_FAVOR_RESET_POSITION_DESCRIPTION"] =
	"Coloca as janelas Buffs de passagem e Obter o Good to Go de volta onde elas aparecem no início."
L["RETURN_FAVOR_SECONDS"] = "Tempo na lista"
L["RETURN_FAVOR_SECONDS_DESCRIPTION"] = "Define por quanto tempo um estranho fica na lista depois do último buff dele."
L["RETURN_FAVOR_BUFFS"] = "Buffs a oferecer"
L["RETURN_FAVOR_BUFFS_DESCRIPTION"] =
	"Define quais dos seus buffs a macro e a janela oferecem. Cada jogador recebe só os que combinam com a classe e o nível dele. Cada personagem tem a própria lista."
L["RETURN_FAVOR_GOOD_TO_GO"] =
	"O Plantão de buffs do Good to Go está listando esses jogadores, então esta janela fica oculta."
L["RETURN_FAVOR_CLOSED"] =
	"Você fechou a janela. Ela volta na próxima vez que você entrar no jogo, ou quando você desligar e ligar esta opção."
-- The window's and the mini-map menu's row that puts the macro on the cursor for an action bar, and its switch.
L["RETURN_FAVOR_MACRO_ROW"] = 'Colocar "Buffs de passagem" nas suas barras'
L["RETURN_FAVOR_MACRO_REMINDER"] = "Mostrar lembrete de macro"
L["RETURN_FAVOR_MACRO_REMINDER_DESCRIPTION"] =
	"Mostra na janela e no menu do minimapa uma linha para colocar a macro nas suas barras de ação, até ela estar em uma."
L["RETURN_FAVOR_OPTIONS"] = "Opções"
-- An icon's tooltip: CAST is its Click, %s who the cast lands on; TAKE_OFF is its Right-Click; CLICK is the gray hint beside CAST.
L["RETURN_FAVOR_TOOLTIP_CAST"] = "Lançar em %s"
L["RETURN_FAVOR_TOOLTIP_TAKE_OFF"] = "Remover da lista"
L["RETURN_FAVOR_CLICK"] = "Clique"
-- The mini-map menu's switch for the window, under Drive-By Buffs.
L["RETURN_FAVOR_MENU_WINDOW"] = "Janela"
-- The mini-map menu's last line under Drive-By Buffs, and the title of the window it opens.
L["GET_GOOD_TO_GO"] = "Obter o Good to Go"
L["GET_GOOD_TO_GO_ABOUT"] = "Buffs de passagem é uma versão leve do Plantão de buffs do Good to Go."
L["GET_GOOD_TO_GO_MORE"] =
	"Quer ficar pronto para a raide com menos preparação? O Good to Go mantém suas bolsas abastecidas, encontra os buffs que faltam e mantém atualizadas suas macros de consumíveis e feitiços."
-- Sits right above the box holding Good to Go's CurseForge link.
L["GET_GOOD_TO_GO_LINK"] = "Baixe o add-on completo no CurseForge."
-- %s is the copy keys, Ctrl+C or Cmd+C.
L["GET_GOOD_TO_GO_COPY"] = "Pressione %s para copiar o link."

--------------------------------------------------------------------------------
-- Options: Wave to Friends
--------------------------------------------------------------------------------

L["TAB_WAVE_TO_FRIENDS"] = "Aceno aos amigos"
L["WAVE_ENABLE"] = "Habilitar aceno aos amigos"
L["WAVE_ENABLE_DESCRIPTION"] =
	"Ativa uma expressão para amigos e colegas de guilda quando você passa o mouse sobre eles."
L["WAVE_DESCRIPTION"] =
	"Cumprimente amigos e colegas de guilda com uma expressão quando passar o mouse sobre eles pelo mundo."
L["WAVE_RULES"] = "Nunca o seu grupo ou raide, e nunca enquanto você está em combate, conjurando ou pescando."
L["WAVE_RESTING_ENABLE"] = "Só na cidade"
L["WAVE_RESTING_ENABLE_DESCRIPTION"] = "Acena somente enquanto você está descansando, em uma cidade ou estalagem."
L["WAVE_COOLDOWN"] = "Recarga para o mesmo jogador"
L["WAVE_COOLDOWN_DESCRIPTION"] = "Define quanto tempo leva até o mesmo jogador poder ser cumprimentado de novo."
-- %s is the default emotes' slash commands, as the client names them.
L["WAVE_EMOTES_RESET_DEFAULTS_DESCRIPTION"] = "Volta a lista para apenas %s."

-- Custom List
L["WAVE_TAB_CUSTOM"] = "Lista personalizada"
L["WAVE_CUSTOM_DESCRIPTION"] =
	"Jogadores que sempre recebem a própria expressão, mesmo acima de Amigos e Guildas. Escolha Nenhuma para nunca fazer expressão para alguém."
-- One of these two follows WAVE_CUSTOM_DESCRIPTION: realm clients, then WoW Forever, which has no realms.
L["WAVE_CUSTOM_NAMES_REALM"] =
	"Nome-Reino corresponde apenas a esse reino; um nome sem reino corresponde a qualquer reino."
L["WAVE_CUSTOM_NAMES_FOREVER"] =
	"Um nome completo corresponde a um só personagem; só o primeiro nome corresponde a todos que o têm."
L["WAVE_CUSTOM_ENABLE"] = "Habilitar lista personalizada"
L["WAVE_CUSTOM_ENABLE_DESCRIPTION"] = "Usa os nomes abaixo antes de Amigos e Guildas."
L["WAVE_CUSTOM_OFF_WARNING"] =
	"A lista personalizada está desligada, então ninguém abaixo recebe a própria expressão."
L["WAVE_CUSTOM_ADD"] = "Adicionar jogador"
L["WAVE_CUSTOM_ADD_DESCRIPTION"] =
	"Digite um nome ou Nome-Reino e depois pressione Enter. Separe vários nomes com vírgulas."
L["WAVE_CUSTOM_ADD_DESCRIPTION_FOREVER"] =
	"Digite um nome completo ou um primeiro nome e depois pressione Enter. Separe vários nomes com vírgulas."
L["WAVE_CUSTOM_EMPTY"] = "Nenhum jogador ainda. Adicione um acima."
L["WAVE_CUSTOM_EMOTE_DESCRIPTION"] =
	"Define a expressão para este jogador, ou Nenhuma para nunca fazer expressão para ele."
L["WAVE_CUSTOM_REMOVE"] = "Remove este jogador da lista."

-- Friends
L["WAVE_TAB_FRIENDS"] = "Amigos"
L["WAVE_FRIENDS_ENABLE"] = "Acenar para amigos"
L["WAVE_FRIENDS_ENABLE_DESCRIPTION"] = "Cumprimenta personagens da sua lista de amigos."
L["WAVE_BNET_ENABLE"] = "Incluir amigos da Battle.net"
L["WAVE_BNET_ENABLE_DESCRIPTION"] = "Cumprimenta também os personagens que seus amigos da Battle.net estão jogando."
L["WAVE_FRIENDS_EMOTES_DESCRIPTION"] =
	"Marque as expressões que podem ser escolhidas para amigos; uma é usada ao acaso."

-- Guilds
L["WAVE_TAB_GUILDS"] = "Guildas"
L["WAVE_MY_GUILD_ENABLE"] = "Acenar para minha guilda"
L["WAVE_MY_GUILD_ENABLE_DESCRIPTION"] = "Cumprimenta membros da guilda da qual você faz parte."
L["WAVE_GUILD_ADD"] = "Adicionar guilda"
L["WAVE_GUILD_ADD_DESCRIPTION"] =
	"Digite o nome de uma guilda e depois pressione Enter. Separe várias guildas com vírgulas. Maiúsculas não importam."
L["WAVE_GUILDS_EMPTY"] = "Nenhuma outra guilda ainda. Adicione uma acima."
L["WAVE_GUILD_REMOVE"] = "Remove esta guilda da lista."
L["WAVE_GUILDS_EMOTES_DESCRIPTION"] =
	"Marque as expressões que podem ser escolhidas para membros da guilda; uma é usada ao acaso."

--------------------------------------------------------------------------------
-- Options: Whisper Message Row
--------------------------------------------------------------------------------

-- The caption beside every whisper box, on Give Thanks, Good News and each Thank You Button; Give Thanks has several boxes, so its caption is plural.
L["WHISPER_MESSAGE"] = "Mensagem de sussurro"
L["WHISPER_MESSAGES"] = "Mensagens de sussurro"
L["WHISPER_RANDOM"] = "Uma é escolhida ao acaso; uma caixa vazia é ignorada."
-- Every Reset row's button, a whisper box's included.
L["OPTIONS_RESET"] = "Redefinir"
L["WHISPER_MESSAGE_RESET_DESCRIPTION"] = "Redefine a mensagem de sussurro para o texto padrão."
-- Give Thanks' Reset, over its three message boxes.
L["WHISPER_MESSAGES_RESET_DESCRIPTION"] = "Volta a primeira mensagem ao texto padrão e limpa as outras duas."
L["WHISPER_MESSAGES_RESET_CONFIRM"] =
	"Redefinir as três mensagens? A primeira volta ao texto padrão e as outras duas são limpas."

-- The whisper composer around every editable whisper's box, on Give Thanks and Good News.
L["SEND_MESSAGES_IN"] = "Enviar mensagens em"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"Define o idioma em que o TFTB escreve para outros jogadores. Escolher outro idioma usa o texto padrão dele, a menos que você tenha escrito o seu."
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"Adicionado a toda mensagem que o TFTB envia, para que outros jogadores saibam que veio de um add-on."
-- TRANSLATORS: each %s is a token, {spell} then {name}, drawn in blue.
L["WHISPER_TOKENS"] = "Marcadores: %s o buff, %s quem lançou"
L["WHISPER_TOO_LONG"] = "Longa demais, então o texto padrão será enviado no lugar."
L["WHISPER_TEST"] = "Enviar teste para mim"
L["WHISPER_TEST_DESCRIPTION"] = "Sussurra o exemplo para você, para ver exatamente como outros jogadores vão ver."

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

-- The words every feature's state and every switch show.
L["MENU_ON"] = "Ligado"
L["MENU_OFF"] = "Desligado"
-- The Drive-By Buffs Window row while its close button has the window hidden.
L["MENU_CLOSED"] = "Fechada"
L["MENU_TOGGLE"] = "Alternar"

-- %d is how many more buffs the list leaves out.
L["MENU_MORE"] = "Mais %d"

-- The button click that does what a menu row does, gray at the row's right.
L["MENU_CLICK_RIGHT"] = "Clique direito"

-- The menu's Options row.
L["MENU_OPTIONS"] = "Opções do TFTB"

-- Give Thanks: the switches, named without their Enable.
L["MENU_PRAISE_DELAY"] = "Atraso do agradecimento"
L["MENU_WHISPER"] = "Sussurro de agradecimento"
L["MENU_PRINT"] = "Avisos de texto"
L["MENU_SOUND"] = "Efeitos sonoros"
-- The heading over the Dispels & Cures switch: what else Give Thanks gives thanks for.
L["MENU_ALSO_THANKS"] = "Também agradece por"

-- %d is how many emotes the Emotes List has checked.
L["MENU_CHECKED"] = "%d marcadas"
L["MENU_CHOOSE_EMOTES"] = "Escolher expressões"
L["MENU_RECENT"] = "Buffs recentes"
L["MENU_RECENT_HELP"] = "Clique para ignorar este buff neste personagem."
L["MENU_RECENT_EMPTY"] = "Nenhum buff de outros jogadores ainda."
L["MENU_IGNORED_HELP"] = "Clique para deixar de ignorar este buff."
L["MENU_IGNORED_EMPTY"] = "Nenhum buff ignorado ainda."

-- %s is the buff's link.
L["MENU_IGNORED_PRINT"] = "%s adicionado a Buffs ignorados."
L["MENU_UNIGNORED_PRINT"] = "%s removido de Buffs ignorados."

-- Wave to Friends.
L["MENU_WAVE_WHEN"] = "Quando acenar"
L["MENU_WHO_WAVES"] = "Quem cumprimentar"
L["MENU_EDIT_CUSTOM"] = "Editar lista personalizada"

--------------------------------------------------------------------------------
-- Defaults
--------------------------------------------------------------------------------

-- The Thank You Button whisper's default, in the client's own language; Give Thanks' and Good News' defaults live in Data/Message-Languages.lua.
L["DEFAULT_WHISPER"] = "Valeu, você é demais! (="
