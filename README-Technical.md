# Thanks for the Buff // Technical Reference

> Code map for working on Thanks for the Buff: where things live, how they connect, and the traps. Where this and the code disagree, the code wins.

## File Map

The packager installs the repo as `Interface/AddOns/TFTB/` (`package-as` in `.pkgmeta`), so `ADDON_NAME` is `TFTB` everywhere: the AceLocale name, every `ns.OPTIONS_REGISTRY` key, the sound path, the LibDataBroker and LibDBIcon name, the menu frame (`TFTBMenu`), the prefix of the custom AceGUI widget types.

```text
Thanks-for-the-Buff/
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── config.yml                       Per-add-on New issue page links
│   │   ├── defect.yml                       Shared from Common-Core: the Defect form
│   │   └── request.yml                      Shared from Common-Core: the Request form
│   └── workflows/
│       ├── ci.yml                           Calls Common-Core: shared files, kits, externals, luac 5.1, luacheck, StyLua
│       ├── issue-labels.yml                 Calls Common-Core: labels a new Defect by its Issue Type
│       └── package.yml                      Calls Common-Core: library refresh, CurseForge and Wago upload
├── .gitattributes                           Shared from Common-Core
├── .gitignore                               Shared from Common-Core
├── .luacheckrc                              Lint config; a new global API goes in read_globals
├── .pkgmeta                                 Externals, package-as TFTB, ignore list (drops Data/Wrath)
├── TFTB_Vanilla.toc                         Classic Era, Season of Discovery included
├── TFTB_TBC.toc                             TBC Anniversary
├── TFTB_Camelot.toc                         WoW Forever; leaves out Good-News.lua and both Good News panels; the only TOC loading Dispels-Cures.lua
├── TFTB_Mists.toc                           MoP Classic, the master list's Extra TOC
├── TFTB_Mainline.toc                        Retail; leaves out Good News as WoW Forever does
├── Data/
│   ├── Flavor.lua                           ns.FLAVOR from the TOC's X-Flavor, ns.EXPANSION, ns.IS_DISCOVERY, ns.DATA_FOLDER
│   ├── Data.lua                             Locale init, palette, registry, constants, timer lists, Good News enums, Thank You rows, the Drive-By Buffs macro's name and its window's numbers, Buff Duty class lists, curated emotes, links
│   ├── Message-Languages.lua                Send Messages In: each language's name and default whispers, loaded in every client
│   ├── Default-Settings.lua                 AceDB defaults; generates Thank You buttons 2 and up
│   ├── Vanilla/                             Classic Era; each file returns early on Season of Discovery
│   │   ├── Emote-Groups-Vanilla.lua         Emote token to Voice, Gesture or Pose
│   │   ├── Game-IDs-Vanilla.lua             Sample spells, Thank You macro icons, Drive-By Buffs' rank lists with their Buff Duty marks, ns.CURE_SPELLS (empty)
│   │   └── Good-News-Abilities-Vanilla.lua  Good News' abilities and items; Drive-By Buffs reads the buffs too
│   ├── Discovery/                           Season of Discovery; listed after Vanilla/, inverse guard
│   ├── TBC/                                 Same three files per folder
│   ├── Camelot/                             Lists no RESURRECT row; the only folder whose ns.CURE_SPELLS has rows
│   ├── Mists/
│   ├── Wrath/                               Forward-prep, no TOC; empty icon list
│   └── Mainline/                            Lists no RESURRECT row
├── Diagnostics/                             Diagnostics-Kit.lua (shared kit) plus Manifests.lua, all of TFTB's part
├── Features/
│   ├── Core.lua                             Version, AceDB init, prune, migrations, ApplyProfile, Dispels & Cures flavor flags, ns.EVENT_NAMES, feature switches and the events each needs, dispatcher, login, combat-end, target and cast handlers
│   ├── Utilities.lua                        Colors, ASCII-only text helpers, client emote catalog, timer steps, secret checks, emote blockers, mouse focus, macro caps, TrimToBytes, spell links, auras, GUID to unit
│   ├── Menu-Kit.lua                         Copied unchanged from Common-Core: the menu renderer and the window calls
│   ├── Minimap-Menu.lua                     What the mini-map menu shows: feature blocks and their flyouts
│   ├── Announcements.lua                    Prints, center-screen notices, signed-off whispers, Good News whisper and its send queue, emotes, duration strings
│   ├── Ignored-Buffs.lua                    Ignored Buffs storage by scope, character keys, current and recent buff IDs
│   ├── Praise.lua                           Praise cooldowns, emote target, whisper pick, the reaction to a stranger's buff or cure, praise held through combat
│   ├── Buff-Tracking.lua                    Detects a stranger's buff: combat log, or UNIT_AURA on WoW Forever and Retail with a catch-up after combat; combat-log dispels; hands revives to Good News
│   ├── Dispels-Cures.lua                    WoW Forever only: pairs a nearby stranger's cure cast with a debuff leaving you
│   ├── Good-News-Abilities.lua              Good News' ability lookup and row labels; every flavor loads it
│   ├── Good-News.lua                        Good News: recipient, pending casts, whisper; not on WoW Forever or Retail
│   ├── Thank-You-Button.lua                 The /thankyou commands' bodies and their macros
│   ├── Buff-Back.lua                        Drive-By Buffs' macro: buffs on offer and their Buff Duty marks, the pick per player, rank by level, writing and renaming the macro
│   ├── Return-Favor.lua                     Drive-By Buffs' switch and its window's data: Buffs to Offer, Good to Go check, closed for the session, strangers held, casts from the window, rows and icons, the macro-on-bars row
│   ├── Wave-To-Friends.lua                  Mouseover greeting: Custom List, Friends, Guilds, wave cooldowns
│   ├── Return-Favor-Window.lua              The Drive-By Buffs window: secure cast icons on the menu plate, their cooldown swipe and range fade
│   ├── Good-To-Go-Window.lua                The Get Good to Go window, opened from the menu
│   └── Minimap-Button.lua                   LibDataBroker launcher and LibDBIcon button
├── Includes/
│   ├── Images/
│   │   ├── Menu-Arrow.tga                   Menu-Kit's sub-menu arrow
│   │   ├── Menu-Plate.tga                   Menu-Kit's plate
│   │   └── Thanks-for-the-Buff.tga          The TOCs' IconTexture
│   ├── Libraries/                           Vendored Ace3, LibDataBroker and LibDBIcon, refreshed from .pkgmeta on release
│   └── Sounds/
│       └── Buff.ogg                         The stranger-buff notification sound
├── Locales/
│   ├── enUS.lua                             Source strings
│   └── deDE.lua ... zhTW.lua                Ten translations
├── Options/
│   ├── Options-Kit.lua                      Copied unchanged from Common-Core: grid, row helpers, registration, opener, One Refresh
│   ├── Options-Utilities.lua                Kit strings, sample whisper, whisper composer, Send Messages In, ns.FEATURES, emote pickers
│   ├── Options-General.lua                  Root panel: pitch, welcome, mini-map switch, Features, /Commands, Good to Go links
│   ├── Options-Emote-Grid.lua               Custom AceGUI checklist widget; ns.DefineEmoteGrid
│   ├── Options-Give-Thanks.lua              Give Thanks: limits, whisper composer with three boxes, notifications
│   ├── Options-Emotes-List.lua              Sub-panel of Give Thanks: its emote grid
│   ├── Options-Ignored-Buffs.lua            Sub-panel of Give Thanks: scope tree, add, promote, remove
│   ├── Options-Return-Buff.lua              Drive-By Buffs panel: the feature's switch, Example, then the window's switch, Reset Position, How Long to List, Show Macro Reminder, Buffs to Offer
│   ├── Options-Good-News.lua                Good News: who gets it, whisper composer; inserts its ns.FEATURES row
│   ├── Options-Good-News-Abilities.lua      Sub-panel of Good News: Tracked Abilities checkboxes by class, then Items
│   ├── Options-Thank-You-Button.lua         One section per Thank You button; ns.MacroToggleRow
│   ├── Options-Wave-To-Friends.lua          Wave to Friends: rules, cooldown, Friends / Guilds / Custom List tabs
│   ├── Options-Profiles.lua                 Stock AceDBOptions table
│   ├── Options-Feedback-Support.lua
│   └── Options.lua                          Registration, /tftb and /thankyou commands
├── LICENSE
├── README.md
├── README-Notes.md                          TFTB's exceptions to the Style Guide
├── README-Technical.md                      This file
└── README-Testing.md                        Manual test plan
```

## Architecture

Five features. **Give Thanks** reacts when a friendly player outside your group buffs you, or (Dispels & Cures, Classic Era, TBC Anniversary and WoW Forever) clears a debuff off you. **Drive-By Buffs** is a macro and a window on one switch (`buffBack.enabled`), working whether or not Give Thanks is on: the macro stays aimed at that player with one of your own buffs, and the window lists your target and the strangers who just buffed you, with a click-to-cast icon per buff they lack. **Good News** whispers a player what you just cast on them, everywhere but WoW Forever and Retail. **Thank You Button** is up to `#Data.THANK_YOU_BUTTONS` slash commands, each with an optional macro, that emote at and whisper your target. **Wave to Friends** emotes at a friend, guildmate or listed name when you mouse over them in the world. A mini-map button opens a menu of every feature's settings but Thank You Button's. No key binding.

### Event Loop

- `Features/Core.lua` owns the only event frame. `ns.EVENT_NAMES` lists every event; feature files attach with `ns.SetEventHandler(event, handler)` (one handler per event, a second attach replaces). The dispatcher calls `ns:LogEvent` first when diagnostics logging is on, then the handler. A feature switched off runs nothing: an event only some features need has an `EVENT_NEEDS` entry in Core, answering nothing (unregistered), true (registered) or a unit list (`RegisterUnitEvent`) from `ns.IsFeatureOn`, which takes a feature's profile table name (`strangers`, `buffBack`, `goodNews`, `wave`). An event with no entry is always registered: the login sequence, and `PLAYER_REGEN_ENABLED`, which a macro waits for when Drive-By Buffs is switched off in combat. `ns.ApplyFeatureEvents` applies them at login, on a profile change and from `ns.SetFeatureOn`, which every `ns.FEATURES` switch writes through; shared handlers check `ns.IsFeatureOn` or `ns.IsDetectingBuffs` (Give Thanks or Drive-By Buffs) for their part. Buff detection switching back on runs `ns.RestartBuffDetection`, so buffs that landed meanwhile thank nobody.

| Event | Handler | Purpose |
|---|---|---|
| `PLAYER_LOGIN` | `OnPlayerLogin` (Core) | `InitializeDatabase`, `ns.ApplyFeatureEvents`, `ns.RegisterOptionsPanels`, `ns:RegisterMinimapButton`, `ns.SetupBuffTracking`, `ns.SetupGoodNews`, `ns:CreateAutoMacro`, in that order |
| `PLAYER_ENTERING_WORLD` | `OnPlayerEnteringWorld` (Core) | Welcome, once per session (`welcomeMessageShown`) |
| `LOADING_SCREEN_DISABLED` | `OnLoadingScreenDisabled` (Buff-Tracking) | Re-arms the safety pause |
| `UPDATE_MOUSEOVER_UNIT` | `OnUpdateMouseoverUnit` (Wave-To-Friends) | Wave to Friends; registered only while the feature is on |
| `PLAYER_REGEN_ENABLED` | `OnPlayerRegenEnabled` (Core) | Calls, each nil-checked: `ns.OnBuffBackCombatEnd` (a Drive-By Buffs macro edit or delete combat held back), `ns.OnBuffTrackingCombatEnd` (WoW Forever and Retail's catch-up on buffs that landed in the fight), `ns.FlushCombatThanks` (Give Thanks' held praise), `ns.OnReturnFavorCombatEnd` (the window's held redraw, or its hide when switched off in combat) |
| `PLAYER_TARGET_CHANGED` | `OnTargetChanged` (Core) | `ns.OnBuffBackTargetChanged` (re-picks the macro's buff for your target) and, while the window may show, `ns.RequestReturnFavorRefresh`; registered only while Drive-By Buffs is on |
| `SPELL_UPDATE_COOLDOWN` | `UpdateCooldowns` (Return-Favor-Window) | The window icons' cooldown swipe; registered only while Drive-By Buffs is on |
| `COMBAT_LOG_EVENT_UNFILTERED` | `OnCombatLogEventUnfiltered` (Buff-Tracking) | Every flavor but WoW Forever and Retail, while any of Give Thanks, Drive-By Buffs or Good News is on. Your `SPELL_RESURRECT` goes to `ns.ClaimGoodNewsResurrect` first; the rest returns unless `ns.IsDetectingBuffs`: buff detection, and `SPELL_DISPEL` of a debuff on you to `ns.HandleStrangersCure` on Classic Era and TBC Anniversary |
| `UNIT_AURA` | `OnUnitAura` (Core) | `target` on every flavor, routed to `OnTargetChanged`; `player` on WoW Forever and Retail only, routed to `ns.OnPlayerAura` (Buff-Tracking's buff detection, which also feeds `ns.OnCureAuraUpdate` on WoW Forever) |
| `UNIT_SPELLCAST_SENT` | `OnUnitSpellcastSent` (Good-News) | Good News: parks a tracked cast and its recipient; `player` and `pet`; only while Good News is on, so not on WoW Forever or Retail |
| `UNIT_SPELLCAST_SUCCEEDED` | `OnUnitSpellcastSucceeded` (Core) | Hands each cast, nil-checked, to `ns.OnGoodNewsCastSucceeded` (releases the parked whisper), `ns.OnCureCastSucceeded` (WoW Forever's stranger cure casts) and `ns.OnReturnFavorCastSucceeded` (marks a buff cast from the window given). Each checks whose cast it was and whether its part is on |

- **Flavor-picked events, at load from `ns.FLAVOR`**: Core lists `UNIT_AURA` and `UNIT_SPELLCAST_SUCCEEDED` everywhere, and the combat log and `UNIT_SPELLCAST_SENT` everywhere but Camelot and Mainline. `UNIT_AURA` is for `target` (Drive-By Buffs), plus `player` on Camelot and Mainline (either buff-watching feature). `UNIT_SPELLCAST_SUCCEEDED` is for `player` and `pet` while Good News or Drive-By Buffs is on, but for every unit on Camelot (`ns.DISPELS_FROM_CASTS`) while Give Thanks is on. Registering the combat log on WoW Forever or Retail errors uncatchably.
- **Dispels & Cures flags** (Core, at load): `ns.DISPELS_FROM_COMBAT_LOG` (Vanilla, TBC), `ns.DISPELS_FROM_CASTS` (Camelot), `ns.DISPELS_AVAILABLE` (either). Mists and Retail go without; the panel, menu and Diagnostics read these flags.
- **Safety pause** (`StartSafetyTimer`, Buff-Tracking): `isReady = false` for `Data.SAFETY_PAUSE` seconds at login and after every loading screen, so the auras reapplied on zoning don't read as fresh buffs. Each call bumps `safetyToken`; only the newest timer restores readiness, then calls `ns.ReadKnownAuras` (WoW Forever and Retail). Both detection handlers return at their first line while not ready, and Good News' `OnUnitSpellcastSent` and Dispels & Cures' cast handler read the same flag through `ns.IsBuffTrackingReady`.
- **Good News runs off spellcast events, never the combat log**, except the Jumper Cables case (`RESURRECT` rows), which waits for the combat log's revive.

### Combat Lockdown

The Drive-By Buffs macro and window, Give Thanks' praise and WoW Forever and Retail's buff detection wait for combat to end (Core's `OnPlayerRegenEnabled`). Everything else refuses, or goes ahead without the blocked part:

- **Options opener**: `ns:OpenOptionsPanel` (Options-Kit) refuses first thing (Style Guide → Combat Guard). The menu's Edit Custom List row also skips its `SelectGroup` in combat.
- **Drive-By Buffs macro**: `ns.ReconcileBuffBack` sets `pending` in combat and returns; `PLAYER_REGEN_ENABLED` reruns it. So a stranger's buff mid-fight re-aims the macro once combat ends, and switching the feature off mid-fight deletes it then.
- **Thank You macros**: `ns.ReconcileMacros` and `ns:DeleteAutoMacro` return in combat, no queue. A macro toggle flipped mid-fight changes the setting; the macro catches up at the next login, profile change, toggle or icon pick.
- **Pick Up Macro** (`ns.MacroToggleRow`): disabled in combat.
- **Give Thanks praise**: in combat, a buff past the ignore check parks in `combatThanks` (one entry per player, every buff they cast) instead of praising. `ns.FlushCombatThanks` sends one praise per player at combat end, re-checking the switch, then `TryPraise` (cooldowns, whisper throttle, blockers) for the first of their buffs that is still on you and not ignored. A player whose buffs all wore off in the fight is let go.
- **Praise emotes**: out of combat, `TryPraise` counts the emote unavailable while `ns.GetEmoteBlocker()` names a reason (casting, fishing pole), and `DeliverPraise` checks again at fire time, since the Thanks Delay can carry it into a fight or a cast. Whispers still go out.
- **Notifications**: the print and sound fire in or out of combat, when the buff is seen, never at the flush. The print's buff-back sentence is left off in combat, since the macro can't be re-aimed until it ends. On WoW Forever and Retail a buff from a fight is only seen at the catch-up below, so its print and sound come then, if it is still on you.
- **Good News**: whispers in combat. A whisper due while `C_ChatInfo.InChatMessagingLockdown` (where the client has it) says yes, or secret, is dropped, not queued.
- **WoW Forever and Retail detection**: `OnUnitAura` skips every update in combat or while `ns.AreAurasSecret()`. Whenever auras can be read and `ns.IsDetectingBuffs`, `ns.ReadKnownAuras` remembers each helpful aura by `auraInstanceID`; at combat end `CatchUpCombatAuras` runs `HandleAddedAura` on each one not remembered, with praise held (`ns.HoldCombatThanks`) and then flushed, so a buff from the fight thanks its player once and re-aims the Drive-By Buffs macro late. While auras still read secret it sets `catchUpPending`, and the next readable `UNIT_AURA` catches up instead. Nothing is caught up before the first full read (`knownAurasRead`).
- **Wave to Friends**: `OnUpdateMouseoverUnit` returns while `ns.GetEmoteBlocker()` names a reason.
- **Drive-By Buffs window**: its icons are secure buttons, so a state driver on the anchor (`[combat] hide; show`) hides it as combat starts; `Refresh` returns in combat, and `ns.OnReturnFavorCombatEnd` asks for the held redraw, or the hide when it was switched off mid-fight. Its close button, drag, Reset Position (`ns.ResetReturnFavorPosition`) and Put Drive-By Buffs on Your Bars (`ns.PickUpReturnBuffMacro`, the menu's row too) do nothing in combat; a profile change in combat sets `positionPending` for the next redraw. Strangers are still noted in combat (`ns.NoteFavor`).
- **Dispels & Cures on WoW Forever**: out of combat only. Its cast handler returns in combat, and Buff-Tracking hands it aura updates only when it can read them.
- **Thank You refusals**: no target or yourself says why center screen (`ns:NoticeMessage`) out of combat, and prints to chat in combat (`Refuse`, Thank-You-Button).

### Emote Blockers

`ns.GetEmoteBlocker()` (`Features/Utilities.lua`) returns why an automatic emote must wait, or nil. Give Thanks and Wave to Friends ask it; Good News never emotes; the Thank You buttons don't, since a press is the player choosing to emote. No setting.

- `"combat"`: `InCombatLockdown()`.
- `"casting"`: `UnitCastingInfo` or `UnitChannelInfo` on `player` returns anything (a secret return counts). An animated emote cancels the cast.
- `"fishing pole"`: `ns.IsFishingPoleEquipped()`, the main-hand item's `C_Item.GetItemInfoInstant` class and subclass (Weapon, Fishing Pole), so it reads the same in every language. Covers the gap between casts as well as the Fishing channel itself.

### Give Thanks: Detect → Classify → Praise

**1. Detect** (`Features/Buff-Tracking.lua`)

- Combat log: only `SPELL_AURA_APPLIED` / `SPELL_AURA_REFRESH` whose dest is the cached `playerGUID`. REFRESH counts: a rebuff earns the same thanks.
- WoW Forever and Retail: `updateInfo.addedAuras` only, full updates skipped, so a recast of a buff you already have is not seen. Each update ends in `ns.ReadKnownAuras` for the combat catch-up.

**2. Classify** (`Features/Buff-Tracking.lua`): a friendly player outside your group.

- Combat log: local `IsPlayerGUID(sourceGUID)` (the `Player-` prefix; the only proof the source is a player, which keeps pet names out of whispers), `COMBATLOG_OBJECT_REACTION_FRIENDLY`, `COMBATLOG_OBJECT_AFFILIATION_OUTSIDER` (affiliation, not a name lookup, because cross-realm names arrive `Name-Realm`), then `IsGroupMemberOrPet` as backstop.
- WoW Forever and Retail: `ResolveAuraCaster` credits through `aura.sourceUnit`, or with none (stranger out of nameplate range) through `C_UnitAuras.GetAuraCasterGUID` + `UnitNameFromGUID`. A pet is traded for its owner (`GetPetOwnerUnit`). Both the credited player and the raw caster are checked against the roster; `UnitIsFriend` is asked only when a unit token exists, since a GUID-only caster who buffed you can't be the other faction.
- `IsGroupMemberOrPet` scans the whole roster (members and pets) by GUID, then by name with realm spaces dropped, because the aura's unit token can be a nameplate, missing, or the pet's.

**3. Praise** (`HandleStrangersBuff`, `Features/Praise.lua`), in order:

1. While Drive-By Buffs is on, and before any Give Thanks gate: `ns.SetBuffBackTarget(sourceName, sourceGUID)`, its macro's target, then `ns.NoteFavor(sourceGUID, sourceName)`, its window's list.
2. Return if `strangers.enabled` is off (it gates only what follows; while Drive-By Buffs is on, detection and the diagnostics aura log keep running without Give Thanks).
3. `ns.GetBuffDuration`: nil = not on you, stop. 0 = live buff with no timer, always passes.
4. Stop under `minBuffDuration`.
5. Print (`printEnabled`) and sound (`soundEnabled`). Never answer to cooldowns. Then `ns.RecordRecentBuff` for the Ignored Buffs picker and the menu's Recent list.
6. Stop if `ns.IsBuffIgnored(spellID)`.
7. In combat, park in `combatThanks` and stop; `ns.FlushCombatThanks` picks up from step 8 when combat ends (Combat Lockdown).
8. `TryPraise` from here: stop if `praise:all` or `praise:<guid>` is running.
9. Clear the whisper (toggle, `PickWhisper` finds a filled box, `TryWhisperCooldown`) and the emote (any `ns.GetPickableEmotes`, no `ns.GetEmoteBlocker()`). Stop if neither clears.
10. Stamp the cooldowns, hand off to `DeliverPraise` (waits `praiseDelay` when `praiseDelayEnabled`, then sends nothing if Give Thanks was switched off meanwhile).

- Every gate settles before the delay timer, so a burst of buffs can't slip past a cooldown inside the delay window.
- **Three whisper boxes** (`whisperMessage`, `whisperMessage2`, `whisperMessage3`): `PickWhisper` picks one filled box at random at send time; empty boxes are skipped.
- The emote target resolves late, at fire time: `target`, `focus`, `mouseover` and the nameplates name whoever holds them in that instant.

### Dispels & Cures

A stranger clearing a debuff off you earns the same thanks as a buff, under `strangers.dispelsEnabled` inside Give Thanks. Where it runs is Core's flags (Event Loop).

- **Classic Era and TBC Anniversary** (`OnCombatLogEventUnfiltered`): `SPELL_DISPEL` with dest you and `auraType` (the 18th field) `DEBUFF`, credited through `IsStrangerSource`, the same friendly-outsider test buffs use. Logged as `DISPEL` while diagnostics logging is on, before the stranger test.
- **WoW Forever** (`Features/Dispels-Cures.lua`, returns at load elsewhere): no combat log, so it pairs two halves within `MATCH_WINDOW`, in either order; both hooks return at once unless `IsOn` (Give Thanks and `dispelsEnabled`). A cast: `ns.OnCureCastSucceeded`, from Core's `UNIT_SPELLCAST_SUCCEEDED` handler on any unit token, a spell on `ns.CURE_SPELLS` (each lists the debuff types it clears), from a friendly player outside your group (`ns.IsPlayerGUID`, `ns.IsGroupMemberOrPet`, exposed by Buff-Tracking), deduped per castGUID (`seenCasts`), since one cast fires once per token that shows the caster. A removal: `ns.OnCureAuraUpdate`, fed by Buff-Tracking's readable `UNIT_AURA` on you, takes `removedAuraInstanceIDs` against `knownDebuffs` (the curable debuffs last read), skipping one within `EXPIRY_SLACK` of running out. `Match` pairs each removal with the earliest cast that clears its type, spends the cast, logs `CURED`, and calls `ns.HandleStrangersCure`.
- **Reaction** (`ns.HandleStrangersCure`, Praise): gates on `enabled` and `dispelsEnabled`; print (`ns:AnnounceStrangerCure`, `MESSAGE_CURED`) and sound; in combat (or while praise is held) parks `cureSpellID` on the player's `combatThanks` entry; else `TryPraise` with the cure's link as `{spell}`. No minimum duration, Ignored Buffs, Recent list, or Drive-By Buffs target or window entry: a cure leaves no buff.
- **Flush**: `ns.FlushCombatThanks` praises a player for a buff still on you first, else for their cure while `dispelsEnabled`.

### Praise Cooldowns

`sessionCooldowns` (`Features/Praise.lua`): one in-memory table, keys namespaced so the throttles never collide on one GUID. Players read "Thanks" (Thanks Limits, Thanks Cooldown, Same-Player Cooldown, Thanks Delay); code, saved keys and locale keys say praise.

| Key | Duration from | Meaning |
|---|---|---|
| `praise:all` | `praiseCooldown` (0 = off) | Since you praised anyone |
| `praise:<guid>` | `cooldown` (`Data.ONCE_PER_SESSION` stamps `math.huge`) | Since you praised this player |
| `whisper:<guid>` | `WHISPER_COOLDOWN` | Since you whispered this player; a floor no setting lowers, against the server's whisper squelch |

`SetCooldown` sweeps lapsed entries on every write. Nothing saved; `/reload` clears all. `ns.GetPraiseCooldownState` reads without stamping, for Diagnostics.

### Drive-By Buffs Macro

Players read Drive-By Buffs (`TAB_RETURN_BUFF`) for the macro, window and panel alike; the macro's code name is Buff Back (`Features/Buff-Back.lua`, `profile.buffBack`, `char.buffBack*`, `ns:BuildBuffBackContextReport`), its data and strings Return Buff (Pitfalls, Four names). `ns.SetReturnFavorOn` (`Features/Return-Favor.lua`) is the feature's one setter: on, it un-closes the window; off, it empties `favors`, runs `ns.ForgetBuffBackTarget`, and the reconcile and refresh it ends in delete the macro and hide the window. Panel `Options/Options-Return-Buff.lua`, its own line in the tree since it runs with Give Thanks off; data `ns.RETURN_BUFF_SPELLS` (each `Data/{Game}/Game-IDs-{Game}.lua`, only IDs that client has; a class with none has no entry), `Data.RETURN_BUFF_RANK_GAP`, `Data.BUFF_BACK_MACRO`. The pick, rank and "has it already" rules are Good to Go's Buff Duty's, lifted, and shared with the Drive-By Buffs window.

- **Buffs on offer** (`ns.GetBuffBackChoices`, read fresh each call since a character learns spells): this class's rank lists in `ns.RETURN_BUFF_SPELLS` (ranks this client has and this character knows), then this class's `AURA` rows from `ns.GetGoodNewsRows` that it knows (each situational). One entry per spell name, since the macro casts by name; sorted by name. Fills `ranksByChoice`, `traitsByChoice` and `familyIds`.
- **Buff Duty marks** on a rank list (`Data.CASTER_CLASSES` comment, and each Game-IDs file's How We Got the Data): `covers` (a party-wide version, never offered itself; its IDs join the `ids` of the buff it covers), `situational` (starts unticked), `manaOnly` (`Data.NO_MANA_CLASSES` skip it), `noCasters` (`Data.CASTER_CLASSES` skip it), `exclusive` (a family, `"BLESSING"`, of which you keep one of your own on a player; a Greater version joins its covered buff's family).
- **Buffs to Offer** (`Features/Return-Favor.lua`): `char.returnFavorBuffs[spellId]` true or false where ticked or unticked; absent reads as offered unless situational (`ns.IsReturnFavorBuffOffered`). `ns.GetReturnFavorBuffs` is the offered list in panel order. `ns.SetReturnFavorBuffOffered` clears `char.buffBackSpell`, reconciles the macro and refreshes the window.
- **Has it** (`ns.UnitHasBuff`): `ns.UnitWearsBuff` (any ID in the buff's `ids`, from anyone) or `HoldsMyOther` (another buff of its `exclusive` family whose `sourceUnit` is `"player"`). Reads nothing while auras are secret.
- **Order per class** (`ns.OrderBuffsForClass`, the macro and the window): buffs made for some classes only (`manaOnly`, `noCasters`) that suit theirs come first, so a Warrior gets Might and a Mage Wisdom before Kings; the rest keep panel order. An unknown class keeps panel order throughout.
- **Pick per player** (`ns.PickBuffFor(class, level, unit)`): the first offered buff, in that order, that `ns.BuffSuitsClass`, that `ns.CanTakeBuff` at their level, and that they don't have where `unit` shows them. The second return is true when there's nothing to give them.
- **Aim** (`PickedSpell`): `"buffer"` while the last buffer is live (`Live`: buffed within `profile.returnFavor.seconds`, timed by the in-memory `buffedAt`) and still lacks a buff; otherwise your target, `"target"`, or `"done"` when TFTB can see they have everything that suits them. `ns.GetBuffBackPick` returns the spell.
- **Target**: `ns.SetBuffBackTarget` (from Praise) saves `char.buffBackTarget`, `buffBackTargetLevel` (`LevelOf`: a held unit or a nameplate), `buffBackTargetClass`, `buffBackTargetGUID` and `buffBackSpell` (false when unseen or secret), stamps `buffedAt`, schedules a reconcile for when the keep time runs out (skipped if switched off by then), then reconciles while on. `ns.GetBuffBackTarget`, `...Level` and `...Class` return nil unless live.
- **Rank** (`ns.GetBuffRankForLevel(spellId, level)`, behind `ns.GetBuffBackRank`, `ns.CanTakeBuff` and `ns.GetBuffCastText`): only where `ns.EXPANSION <= 3` (spell ranks exist). The highest known rank whose learned level minus `RETURN_BUFF_RANK_GAP` the level reaches; the lowest, flagged `tooLow`, when none does; no rank text for your highest. Rank text is `C_Spell.GetSpellSubtext`. The macro ranks for the buffer's level while aimed at them, else your target's.
- **Macro** (`ns.ReconcileBuffBack`, chained from the end of `ns.ReconcileMacros`, so it runs at login, on profile change and on every Thank You reconcile; also on target change and your target's `UNIT_AURA` through `ns.OnBuffBackTargetChanged`): one account-wide macro. `MacroBody`: aimed at a live buffer you don't have targeted, `/cleartarget` + `/targetexact <name>` + `/cast [help] <cast text>`, the name's hyphen turned back to a space on WoW Forever; at your target, or the buffer while you have them targeted (`TargetingThem`, by GUID), a bare `/cast`; `"done"`, `/stopmacro`. `ns.GetBuffBackExpectedMacro` returns the body for Diagnostics. Created only under `Data.MAX_GLOBAL_MACROS`; edited when the body or icon (the picked buff's `C_Spell.GetSpellTexture`, `Data.THANK_YOU_DEFAULT_ICON` when the game gives none) differs; deleted when switched off. First `RenameOldMacro` (Migration Chain), then a copy at an index past `Data.MAX_GLOBAL_MACROS` (a per-character macro) is deleted.
- **No buff to cast** (a Warrior): the macro is left as the last character wrote it. The panel says so (`RETURN_BUFF_NONE`), and `ns.IsBuffBackBlockedByMacroCap` drives the macros-full line, counting only buffs ticked under Buffs to Offer (`ns.GetReturnFavorBuffs`).
- **The stranger print's buff-back sentence** (`ReturnBuffReady`, `Features/Announcements.lua`): `MESSAGE_BUFFED_RETURN` naming the macro is appended only while the switch is on, the macro exists, you're out of combat, this character has a buff on offer, and `ns.GetBuffBackTarget()` is the buffer. The buff-on-offer check matters because the profile is shared: a Warrior has the switch on, but the account-wide macro is another character's.

### Drive-By Buffs Window

Data in `Features/Return-Favor.lua`, drawing in `Features/Return-Favor-Window.lua` (titled `TAB_RETURN_BUFF`, the Short Name set on Menu-Kit with `Kit.SetText` at load). Settings `profile.returnFavor` (`windowEnabled`, `seconds` from `Data.RETURN_FAVOR_SECONDS_CHOICES`, `macroReminder`, `point`); Buffs to Offer as for the macro. Lifted from Good to Go's Buff Duty window, trimmed to strangers and your target. Runs only while `buffBack.enabled` is on; `windowEnabled` hides the window alone.

- **Held strangers** (`favors`, in memory, by GUID): `ns.NoteFavor` from Praise for every stranger buff, only while the feature and `windowEnabled` are on. Kept `seconds` from their latest buff; past `Data.RETURN_FAVOR_MAX` the one who buffed longest ago goes. `ns.DismissFavor` (an icon's right-click) drops one; switching the feature off drops all.
- **Closed for the session** (`closedForSession`, in memory): the close button (`ns.CloseReturnFavorWindow`) hides the window until the next login or reload and keeps the list, so the macro carries on. `ns.ReopenReturnFavorWindow` (the menu's Window row, the window's own switch) and `ns.SetReturnFavorOn` bring it back sooner. The panel and the menu say so while it is closed (`ns.IsReturnFavorWindowClosed`).
- **Rows** (`ns.BuildReturnFavorRows`): your target first (`TargetRow`: any living, connected player you can assist who lacks an offered buff, group members included; it claims a stranger it lists, so no one shows twice), then the strangers, newest first. A stranger past their time or now in your party or raid is dropped. A buff a reachable stranger already has is marked `given` and stays so; a stranger with every suiting buff given is dropped. Each icon carries the rank their level takes (`ns.GetBuffRankForLevel`) and its `macrotext`; your target's also `isTarget`, which leaves out the right-click, since that row follows your target.
- **Given by cast**: a stranger with no unit token can't be asked what they wear, so an icon's `PreClick` notes the cast (`ns.NoteReturnFavorCast`), and your cast of that spell name succeeding within `CAST_WINDOW` marks it `given` (`ns.OnReturnFavorCastSucceeded`). One that never goes off leaves the icon.
- **Cast text**: a stranger's icon `TargetMacro` (`/cleartarget`, `/targetexact <name>`, `/cast [help] <cast text>`, the macro's shape); your target's icon a bare `/cast [help]`. The found stranger stays targeted on purpose: that is how the target `UNIT_AURA` sees the buff land and the icon drop.
- **Shows** only while `ns.IsReturnFavorWindowOn()` (both switches on, not closed this session, and `ns.IsGoodToGoListingFavors` false) and a row exists. Good to Go is read off its raw `GoodToGoDB.global.buffWindow` (`enabled`, `favorEnabled`, `showClasses[class]`); a key it never saved reads as its default, on.
- **Redraw**: every trigger goes through `ns.RequestReturnFavorRefresh` (folded by `REFRESH_DELAY`); while shown a ticker redraws every `TICK_SECONDS`, since time running out and a buff landing on a stranger send no event. `Render` skips an unchanged `Signature` (built from each icon's `macrotext`), keeps the width while the cursor is over the window (`heldWidth`) so a cast never slides an icon away, and runs under `xpcall`: an error hides the window rather than leave icons aimed at old names.
- **Icons**: pooled `SecureActionButtonTemplate` buttons, `type1` = `macro` with the `macrotext`, registered for both click halves; `PostClick` takes a right-click's up half as dismiss. Highlight and tooltip show only while the window is active (`Kit.IsWindowActive`), followed by one `hovered` frame's `OnUpdate`.
- **Cooldown and range**, between redraws, on alpha and the cooldown frame only: `UpdateCooldowns` on `SPELL_UPDATE_COOLDOWN`, `UpdateRange` every `RANGE_SECONDS`. A stranger with no unit token, or a secret answer, reads as in range: a wrong fade would hide a buff you could cast.
- **Lines under the rows**: Put Drive-By Buffs on Your Bars (`L["RETURN_FAVOR_MACRO_ROW"]`, in the menu's block too) while `ns.ShowsReturnBuffMacroRow`: `macroReminder` on, and `ns.IsReturnBuffMacroOnBars` not finding `Data.BUFF_BACK_MACRO` in any of `ACTION_SLOTS`. A click runs `ns.PickUpReturnBuffMacro`, which makes the macro if it's missing and picks it up (or prints that macros are full). Then the Options line (`Kit.AddOptionsLine`: Buffs to Offer, Show Macro Reminder, TFTB Options), shown only while active; the anchor's height switches between `heightWithOptions` and `heightWithoutOptions`, out of combat.
- **Position**: saved as the anchor's top-right corner in `point`, so the close button stays put as the window grows; false is `DEFAULT_X`, `DEFAULT_Y` from center. `ns.ApplyReturnFavorProfile` (from `ns:ApplyProfile`) re-reads it.
- **Get Good to Go window** (`Features/Good-To-Go-Window.lua`, `ns.ShowGoodToGoWindow`): opened from the menu's Drive-By Buffs block while Good to Go isn't loaded (`ns.IsGoodToGoLoaded`). A plate window in `UISpecialFrames`; its box always holds and selects `ns.GOOD_TO_GO_LINKS.CURSEFORGE`, with the copy keys named for Mac or not. Dragged by its title bar only, its top-center saved in `profile.goodToGoWindow.point`; Reset Position on the Drive-By Buffs panel resets it too (`ns.ResetGoodToGoWindowPosition`). Nothing secure, so it stays open in combat.

### Good News: Sent → Succeeded → Whisper

Two files. `Features/Good-News-Abilities.lua` (every flavor, since Drive-By Buffs reads it) builds the lookup; `Features/Good-News.lua` (not in `TFTB_Camelot.toc` or `TFTB_Mainline.toc`) runs the feature. Settings in `ns.db.profile.goodNews`; rows in `ns.GOOD_NEWS_ABILITIES` (`Data/{Game}/Good-News-Abilities-{Game}.lua`).

- **Row shape**: `class` (nil = Items group), `detect` (`Data.GOOD_NEWS_DETECT`: `AURA`, `CAST`, `RESURRECT`), optional `labelItem` and `noDuration`, and `triggers`, each `{ spell, aura, item }` (one per rank or variant).
- **Lookup** (`BuildLookup`, once at login via `ns.SetupGoodNews`, lazily otherwise): `castLookup` is keyed by the trigger's **cast** spell ID, what the spellcast events carry. Each record holds its `watchedId` (the aura ID on an `AURA` row, else the cast), `itemId`, and `auraId` (the watched ID on an `AURA` row without `noDuration`, else nil = no duration in the whisper). A trigger whose spell and watched ID both fail `C_Spell.DoesSpellExist` is dropped; a row left empty is skipped. `RESURRECT` rows are skipped on Camelot and Mainline. Every item named is `C_Item.RequestLoadItemDataByID`'d here so labels and links have names later. `ns.GetGoodNewsRows` serves the same build to the panel, Drive-By Buffs and Diagnostics; `ns.GetGoodNewsCastRecord` to the feature; `ns.GetGoodNewsRowLabel` labels a row.
- **Watched**: `ns.IsGoodNewsWatched(watchedId)` is `watched[id] ~= false`, so a row with no saved choice is ticked.
- **1. Sent** (`OnUnitSpellcastSent`): gates on `ns.db`, `ns.IsBuffTrackingReady()`, `enabled`, plain args, a watched record. `ResolveUnitByName` maps the target name back to a unit (`target`, `mouseover`, `focus`, then party or raid), skipping secret identities; an unmatched name is dropped, never guessed. The unit's GUID must start `Player-` and not be you. `scope ~= "ALWAYS"` requires `IsGroupMember` (a secret answer counts as no). The cast parks in `pending[castGUID]` with name, GUID, unit, `auraId`, the link (`AbilityLink`: the item's link for an item row, else `ns.GetBuffLink`) and a `resurrect` flag.
- **2. Succeeded** (`ns.OnGoodNewsCastSucceeded`, from Core's handler): pops the parked cast and calls `Announce`. It and the claim below return while Good News is off. A `resurrect` cast stays parked: Jumper Cables succeed whether or not the target gets up, so its whisper waits for `ns.ClaimGoodNewsResurrect` (called from Buff-Tracking on your `SPELL_RESURRECT`, matched on dest GUID and spell, since the combat log carries no castGUID).
- **3. Whisper** (`Announce`): `recent["guid:spellID"]` suppresses a repeat within `REPEAT_GAP`. After `AURA_SETTLE` it reads the duration off the held unit with `ns.GetBuffDuration`, only while auras and identity are plain and `ns.UnitHasGUID` still matches (the player may have retargeted), under `pcall`; then `ns:WhisperGoodNews`.
- **Lifetimes**: `Sweep` (on every Sent and claim) drops `pending` past `PENDING_TTL` (an interrupted cast) and `recent` past `REPEAT_GAP`. All in memory.
- **Whisper shape** (`Features/Announcements.lua`): `ns.FillGoodNewsWhisper` swaps `{spell}` for the whole ability phrase and `{name}` for the short name, then `SignOff`. The phrase is the link plus `ns.GetGoodNewsDurationClause` (`goodNewsFor` in the language messages go out in, `|4` plural resolved by `ResolvePlurals`) only when the rounded duration is between 0 and `GOOD_NEWS_MAX_SECONDS`, so one template covers buffs and one-shots:

  ```text
  {rt1} Good News! You have [Power Infusion] for 15 Seconds // TFTB
  ```

  `ns:BuildGoodNewsWhisper` falls back to `ns.GetDefaultGoodNewsWhisper()` past `ns.CHAT_MESSAGE_MAX_LENGTH`, like Give Thanks.
- **Send queue** (`QueueWhisper`): whispers go out `WHISPER_GAP` apart so a run of casts (scrolls round a raid) doesn't trip the chat squelch; an empty queue sends at once. `SendWhisper` drops a whisper while `C_ChatInfo.InChatMessagingLockdown()` returns true or secret. `ns:WhisperGoodNewsTest` (Send Test to Me) bypasses the queue.
- **Absent on WoW Forever and Retail**: `ns.ClaimGoodNewsResurrect`, `ns.BuildGoodNewsOptions` and the Good News `ns.FEATURES` row don't exist there. Buff-Tracking, `ns.RegisterOptionsPanels`, Manifests' wrapper and the Good News Context report each test for them first.

### Emote Targeting

An emote that reaches nobody reads as a bug: emote at the buffer or not at all.

- **`ResolveEmoteTarget`** (Praise): `ns.GetUnitByGUID` (you, group, then `target` / `focus` / `mouseover`), then `GetNameplateByGUID` (`nameplate1` to `MAX_NAMEPLATES`). A held unit must pass `CanWitnessEmote` (`UnitIsVisible`, then `UnitInRange` where it answers plainly) or the result is nil = no emote. No unit: the bare name via `Ambiguate(name, "short")`; the client never resolves `Name-Realm`.
- **Any unit token beats the name**: on WoW Forever a shortened name can fail to resolve and fall back to the undirected emote, so the nameplate scan catches the untargeted stranger beside you before the name path.
- **`CanWitnessEmote` is deliberately loose**: emote text carries at say range, which no API measures. Loose costs an unseen emote; tight silently drops deserved thanks.
- **Known gap**: no API tests whether a name resolves, so a stranger with no nameplate reached by name may still get the undirected emote. Dropping the name fallback would drop every stranger with nameplates off or out of view.
- **Chokepoint**: `ns:DoRandomEmote` and `ns:DoEmoteToken` (Announcements) refuse a nil target, and `DoEmoteToken` refuses a token the client lacks.

### Client Emote Catalog and Checklists

- **`ns.GetEmoteCatalog`** (`Features/Utilities.lua`) reads the running client's `EMOTE<n>_TOKEN` / `EMOTE<n>_CMD<n>` globals instead of a data file, because the set differs per expansion. Scans to `MAXEMOTEINDEX` (`EMOTE_SCAN_CEILING` backstop) since indices are sparse; dedupes tokens listed twice; skips `SKIPPED_EMOTE_TOKENS`; sorts by slash command, case-insensitive. Built once per session. `ns.IsClientEmote` and `ns.GetEmoteCommand` read the same build.
- **`ns.GetPickableEmotes`** (Announcements) drops saved tokens this client can't perform (another flavor's emote, a retired key), since `PerformEmote` with a bad token is a silent no-op.
- **`Data.EMOTES`**: the curated praise tokens. Give Thanks' defaults and Thank You Button 1's whole checklist (`ns.DefineEmoteGroup`, Options-Utilities). Tokens only; the client writes each line in the player's language.
- **`ns.EMOTE_GROUP_BY_TOKEN`** (`Data/{Game}/Emote-Groups-{Game}.lua`) sorts tokens into `Data.EMOTE_GROUPS`; unlisted is Text (`ns.GetEmoteGroup`).
- **`ns.DefineEmoteGrid`** (`Options/Options-Emote-Grid.lua`) draws the whole catalog, grouped, in `Data.EMOTE_GROUPS` order, as one custom AceGUI widget (`WIDGET_TYPE`, `<ADDON_NAME>_EmoteChecklist`) per group, not one AceConfig toggle per emote: a toggle per emote froze the screen on every click because AceConfig rebuilds every widget after each change. The widget keeps its checkboxes; a redraw re-reads checked states; a click writes to the profile and ends in `ns.RefreshSettings()`, so the Reset row and the menu follow, and the kept widget makes that redraw cheap.
- **Grid IDs**: each grid registers a model in `models[gridId]`, and each widget's option name is `"<gridId>:<group>"`, so a recycled widget finds the right model. Three grids today: `strangers` (Emotes List, the default), `waveFriends`, `waveGuilds`. Each takes its own `key`, `defaults`, `registry` and `width` through `opts`.
- **Session caches**: `ns.GetEmoteSelectChoices` (single-emote dropdowns: Thank You Buttons 2 and up, Custom List rows) and `IconChoices` (Options-Thank-You-Button) build once, since neither list can change in a session.

### Chat Output

All in `Features/Announcements.lua` unless named.

- **Prints** open with `ns.GetPrintPrefix()` (`TFTB //`, a `README-Notes.md` exception). `ns:PrintMessage` wraps the body in the TEXT color only when it holds no `|c`, so an outer `|r` never cuts off an embedded link or class color. The stranger print is `MESSAGE_BUFFED` with the name class-colored from `GetPlayerInfoByGUID`, plus the buff-back sentence when the macro is aimed at that buffer (Drive-By Buffs Macro); the cure print is `MESSAGE_CURED` the same way. `ns.ColorNameByClass` is the shared class-coloring, also used by the menu and the window.
- **Center screen** (`ns:NoticeMessage`): `UIErrorsFrame`, in the palette's `OFF` red, opening with the Short Name. Only for a key press that did nothing (the Thank You buttons, out of combat).
- **Give Thanks whisper**: `ns.FillThanksWhisper` swaps `{spell}` in the picked box for the link and `{name}` for the buffer's short name (`Ambiguate`), then `SignOff` gives it the marker-and-brand shape:

  ```text
  {rt1} Thanks for the [Arcane Intellect] // TFTB
  ```

  `TrimSentBody` strips trailing `CLOSING_MARKS` and a leading `OPENING_MARKS` entry, matched as whole UTF-8 sequences. `ns:BuildThanksWhisper` is what sends: past `ns.CHAT_MESSAGE_MAX_LENGTH` with the link in, it sends `ns.GetDefaultThanksWhisper()` instead of being rejected.
- **Send Messages In** (`profile.messageLanguage`, read through `ns.GetMessageLanguage`) is the language other players read, separate from the UI's locale, one setting for Give Thanks and Good News. AceLocale loads only the client's own Locales file, so every language's sent defaults (`giveThanks`, `goodNews`, `goodNewsFor`) live in `Data.MESSAGE_LANGUAGES` (`Data/Message-Languages.lua`), which loads everywhere. English (`Data.DEFAULT_MESSAGE_LANGUAGE`) whatever the client; a saved code no longer listed reads as English. Spell links still carry the sender's client's spell name.
- **Language switch** (`ns.SetMessageLanguage`, Options-Utilities, called by the panel and the menu): for each `LANGUAGE_DEFAULTS` entry, swaps `whisperMessage` to the new language's default only when it still equals the old language's default; nobody's own words change.
- **Thank You whispers** go out unbranded through `ns:Whisper`, exactly as typed (a `README-Notes.md` exception), only to a same-faction target. `ns.FillThankYouWhisper` (Thank-You-Button) swaps `{name}` and cuts to `ns.CHAT_MESSAGE_MAX_LENGTH` with `ns.TrimToBytes`; the box is also cut on save. Default text is the client locale's `DEFAULT_WHISPER`, not a Send Messages In language (a `README-Notes.md` exception).
- **Spell links** are hand-built in `ns.GetSpellLink` (Utilities) as `|Hspell:<id>:0|h` in `ns.SPELL_LINK_COLOR`. Classic's native link lacks `:0`, and `SendChatMessage`'s validator strips such a link to the bare name. Native is the fallback only for a spell with no name.
- **Durations** (`ns.FormatDuration`) use the client's `D_SECONDS` / `D_MINUTES` / `D_HOURS`. `ResolvePlurals` expands their `|4singular:plural;` escape, which `SendChatMessage` rejects; handles three-form Slavic plurals. Every step of the timer lists is a whole number of seconds, minutes or hours, so the largest whole unit states it exactly (60 reads 1 Minute).

### Thank You Button

- **`Data.THANK_YOU_BUTTONS` is the whole definition**: per row `profileKey`, `macroName`, `command`, optional `singleEmote`. Defaults (`Data/Default-Settings.lua`), options sections (`AddButtonSection`), slash commands (`SlashCmdList["TFTB_THANKYOU<n>"]`, `Options/Options.lua`), macros and Diagnostics' Message Length rows are all generated from it.
- **`singleEmote` changes the stored shape**: `emote` (one token, `""` = none, a dropdown) instead of `emotes` (a set, a checklist). Button 1 has no `singleEmote` and is on by default; the rest start off. `RunThankYou` and the options panel branch on it.
- **`ns.ReconcileMacros`** makes the macro list match the profile: creates missing switched-on macros, re-icons ones that differ (`EditMacro(index, nil, icon)` keeps name and body), deletes switched-off ones, then calls `ns.ReconcileBuffBack`. Runs at login, from `ns:ApplyProfile` (profile change / copy / reset), and on an icon pick. Re-reads `GetNumMacros()` per macro, stopping at `Data.MAX_GLOBAL_MACROS`. A button with no settings table is never reconciled downward.
- **Macro caps**: `Data.MAX_GLOBAL_MACROS` and `Data.MAX_CHARACTER_MACROS`, set in `Features/Utilities.lua` (not `Data/Data.lua`), read `Constants.MacroConsts` (Mists' engine), then the `MAX_ACCOUNT_MACROS` / `MAX_CHARACTER_MACROS` globals (Classic's), then a literal fallback.
- **Icons**: `ns.GetThankYouIcon` falls back to `Data.THANK_YOU_DEFAULT_ICON` when the saved icon isn't in this client's `ns.THANK_YOU_MACRO_ICONS`, since profiles travel between flavors. An icon row's second field names the button that starts on it (`startingIcons` in Default-Settings).
- **Pick Up Macro**: `ns.MacroToggleRow` (Options-Thank-You-Button) puts the macro switch and a `PickupMacro` button on one row; the Drive-By Buffs panel passes it the feature's own switch.
- **`ns.RunThankYou`** requires a player target that isn't you; a refusal goes center screen out of combat and to chat in combat (`Refuse`). When the target's identity is secret (WoW Forever and Retail), it skips both checks and the whisper but still emotes at `"target"`.

### Wave to Friends

`Features/Wave-To-Friends.lua`, settings in `ns.db.profile.wave`.

- **Gates, in `OnUpdateMouseoverUnit` order**: `wave.enabled`; `restingOnly` vs `IsResting()`; no `ns.GetEmoteBlocker()` (combat, casting, fishing pole); `ns.IsMouseOverWorld()` (cursor on `WorldFrame`, never a unit frame or nameplate; `GetMouseFoci` or `GetMouseFocus` picked once at load); identity not secret; a player, not you; not in your party or raid; a plain GUID not on cooldown.
- **`PickGreeting`, first match wins**: Custom List (`customEnabled`, `players[full]` then `players[bare]`) → Friends (`friendsEnabled`, `C_FriendList.IsFriend`, plus `C_BattleNet.GetAccountInfoByGUID` when `bnetFriends`) → Guilds (`guilds[normalized]`, or your own guild when `myGuildEnabled`). Custom List returns one token (`ns:DoEmoteToken`); Friends and Guilds return a token set (`ns:DoRandomEmote`).
- **A Custom List entry set to None** returns `""`: still a match, so it blocks Friends and Guilds and spends the cooldown, and `DoEmoteToken` plays nothing. That is how a name is kept from ever being waved at.
- **Cooldown**: `waveCooldowns[guid]`, in memory, swept on write. `cooldown` comes from `Data.WAVE_COOLDOWN_CHOICES`; 0 is Once per Session, stored in the table as `math.huge` so the sweep never drops it and only a `/reload` ends it.
- **Name keys** (`ns.NormalizeWaveName`, `UnitKeys`): realm clients key `name` (any realm) or `name-realm`, with the realm's spaces, hyphens and apostrophes dropped (`NormalizeRealm`), because the client says `AzjolNerub` where players type `Azjol-Nerub`. WoW Forever (`REALM_FREE`) keys `first last` or `first`, a typed hyphen read as the space; `UnitNameUnmodified` is read first because `UnitName` can return the first name alone. Guild keys are `ns.NormalizeGuildName` (case and runs of spaces folded); the value keeps the name as typed. Every fold is ASCII only (`ns.LowerAscii`, `ns.TrimText`, `ns.CollapseSpaces` in Utilities).

### Ignored Buffs

`Features/Ignored-Buffs.lua`; panel in `Options/Options-Ignored-Buffs.lua`. Each entry matches one exact spell ID (a `README-Notes.md` exception).

- **Scopes**: All Characters in `ns.db.global.ignoredBuffs`, each character in its `char.ignoredBuffs`, all `[spellId] = true`. `ns.IsBuffIgnored` checks both for the character being played.
- **Scope keys**: `ns.LIST_SCOPE_GLOBAL` (asterisks, which no character name can contain) or an AceDB char key. `ns.GetIgnoredBuffsForScope` resolves the current character through `ns.db.char` (the table the praise check reads) and every other one straight from `ns.db.sv.char`, since AceDB materializes only the current character and strips empty tables at logout. Reads return nil there; writes pass `createIfMissing`.
- **Promote, not copy**: `ns.SetBuffIgnoredInScope(LIST_SCOPE_GLOBAL, id, true)` clears that ID off every character's list. Removing from All Characters restores it to no one.
- **Tree**: All Characters, a disabled blank row, then each character in class color (`ns.GetCharacterDisplayName`, from the `classToken` each saves at login). The current character always shows; others only with a non-empty list. Scope groups are keyed by scope key, not position, so the tree's remembered selection never jumps to another character. `Kit.PrepareTree` (in `ns.RegisterOptionsPanels`) seeds the sidebar width and reselects the current character on every hide.
- **Adding**: a picker (`RecentChoices`) offering current buffs (`ns.GetPlayerBuffIds`, empty while auras are secret) then this session's worn-off stranger buffs (`ns.GetRecentBuffs`, labelled with the caster in class color), or a box taking a spell ID or shift-clicked link (`ParseSpellId`). A buff All Characters already covers isn't offered or added to a character pane.
- **Recent buffs** (`ns.RecordRecentBuff`, called by `HandleStrangersBuff` after the notification and before the ignore check): in memory, newest first, one entry per spell (latest caster wins), capped at `RECENT_BUFFS_MAX`. It exists because a player decides to ignore a buff right after its thank-you, by when a short one has worn off.

### Mini-map Button and Menu

- **Button** (`Features/Minimap-Button.lua`): a LibDataBroker launcher (`ns.dataBrokerObject`) wearing `Data.THANK_YOU_DEFAULT_ICON`, registered with LibDBIcon at login against `ns.db.profile.minimap`. `OnEnter` shows the menu on hover; `OnClick` hands every click to `ns.minimapMenu:HandleClick`. `ns:ApplyMinimapButton` re-reads the profile's table (from `ns:ApplyProfile` and the General panel's switch, which writes `minimap.hide`).
- **On Camelot and Mainline** the icon is sized, anchored and circle-masked directly on the LibDBIcon button rather than through `SetButtonIcon`.
- **Menu** (`Features/Minimap-Menu.lua` on `Features/Menu-Kit.lua`): `Kit.CreateMenu` with `BuildMainEntries` (header, one `Kit.FeatureBlock` per `ns.FEATURES` row that has a `BLOCKS` entry and passes its `gate`, then `Kit.OptionsRow`), `FLYOUTS` and `afterChange = ns.RefreshSettings`.
- **`BLOCKS`**, keyed by the feature's `setting`: Give Thanks (Right-Click, `giveThanks` flyout), Drive-By Buffs (no flyout of its own: `ReturnFavorRows` puts, only while the feature is on, a note naming who it is aimed at in class color, nobody, or that macros are full (`ReturnBuffNote`); then the window's switch, or a gray Closed that a click reopens while its close button has it hidden; a Buffs to Offer row, offered over known, opening the `returnFavorBuffs` flyout; and Put Drive-By Buffs on Your Bars while `ns.ShowsReturnBuffMacroRow`; its `after` adds Get Good to Go under Toggle while Good to Go isn't loaded; `macro` formats its description with `Data.BUFF_BACK_MACRO`; shown only to a character with a buff to cast), Good News (`goodNews` flyout: Who Gets It, this class's Tracked Abilities, Items; only where Good News adds its feature), Wave to Friends (`wave` flyout). Right-Click is the one extra click; Left-Click opens and holds the menu. A block's Toggle flips through its `ns.FEATURES` row's `apply` where it has one, so every switch goes through `ns.SetFeatureOn`.
- **Flyouts**: `giveThanks` (whisper switch, Send Messages In, print, sound, Dispels & Cures under Also Thanks For where `ns.DISPELS_AVAILABLE`, Emotes List count (`ns.CountCheckedEmotes`, the same count Give Thanks' panel shows) with a link to the panel, then three flyouts of their own so this one stays short, the last two with their counts: `limits` (the three limits, and Thanks Delay as one Off-or-length pick list), `recentBuffs` (a click ignores on this character) and `ignoredBuffs` (a click un-ignores in both scopes; capped by `IGNORED_LIST_MAX`); each of those two says what a click does in a gray note on top, not in row tooltips); `goodNews` (Who Gets It, read the panel's way so anything but `"ALWAYS"` shows as `GROUP`; then a toggle per `ns.GetGoodNewsRows` row of this character's class, then the Items rows, each sorted by label and writing every `watchedIds` entry like the Tracked Abilities panel); `wave` (a When heading, resting, cooldown, who waves, a link to the Custom List tab); `returnFavorBuffs` (a toggle per buff this character knows, through `ns.SetReturnFavorBuffOffered`, as on the window's Options line). `giveThanks`, `goodNews` and `wave` return nothing while their feature is off. `FLYOUTS.goodNews` is defined on every flavor but reached only where Good News adds its `ns.FEATURES` row. Rows write the profile directly and the menu's `afterChange` refreshes.
- **Dropdown reads match the panels**: every timer row reads through `ns.NextStepUp` over the same `Data` list, labelled by `TimerValues` (or `WaveCooldownValues`), so the menu and panel show the same step for an off-list saved value. `TimerChoices` reorders the choices for display only (Once per Session, longest to shortest, Off last); the `Data` lists stay ascending, which `ns.NextStepUp` and the panels read.

### Options Panels

All on `Options/Options-Kit.lua` (`ns.OptionsKit`): rows, widths, `Kit.Example`, `Kit.ResetRow`, `Kit.HideAllExcept`, `Kit.FeatureSwitch(es)`, `Kit.RegisterPanel`, `ns:OpenOptionsPanel`, and `ns.RefreshSettings`, which notifies every `ns.OPTIONS_REGISTRY` panel and redraws the open menu. Every setter ends there.

- **Registration** (`ns.RegisterOptionsPanels`, `Options/Options.lua`), tree order: General (root), Give Thanks, then its Emotes List and Ignored Buffs; Drive-By Buffs (top level, not under Give Thanks); Good News and Tracked Abilities (skipped on WoW Forever and Retail); Wave to Friends; Thank You Button; Profiles; Feedback & Support; Diagnostic Tools. Every panel registers as its builder, rebuilt on every repaint. A child passes its parent's registry key; the kit resolves it to the captured category ID.
- **Feature switches**: `ns.FEATURES` (Options-Utilities) lists Give Thanks, Drive-By Buffs and Wave to Friends; `Options/Options-Good-News.lua` inserts Good News at position 3 at load. General's Features section (`Kit.FeatureSwitches`, each captioned with the feature's name alone), each feature panel's `Kit.FeatureSwitch` and the menu's blocks all read it. Every row carries `apply`, through `ns.SetFeatureOn` (Drive-By Buffs' through `ns.SetReturnFavorOn`; `Kit.FeatureSwitch` writes through `apply`), and Drive-By Buffs' has a `gate` (a buff to cast, for the menu's block).
- **`Kit.HideAllExcept`** hides every arg not in `keep` while the switch is off, run over the finished args table, so a control added later is covered, and composed with each arg's own `hidden`. Wave's tabs are the exception: left out of the table while off (see Pitfalls). Emotes List, Ignored Buffs and Tracked Abilities stay open while their feature is off and show a `Kit.StatusLine` saying so.
- **Give Thanks' Emotes List section**: the checked count (`ns.CountCheckedEmotes`, shared with the menu) beside a Choose Emotes button that opens the `EmotesList` child panel; the checklist itself lives only there.
- **Give Thanks' Dispels & Cures section**: every arg hidden by `NoDispels` where the client can't tell who cured you; on WoW Forever the description adds `DISPELS_OUT_OF_COMBAT`.
- **Drive-By Buffs panel**: the feature's switch with Pick Up Macro beside it, its warnings and Example; then `AddWindowOptions`: a silver line while Good to Go lists these strangers or the window is closed for the session, the window's switch with Reset Position as its row control, How Long to List (`ns.NextStepUp` over `Data.RETURN_FAVOR_SECONDS_CHOICES`), Show Macro Reminder (it stays while the window is off, since the menu's row reads it too), and Buffs to Offer, one full-width toggle per `ns.GetBuffBackChoices` entry, serving the macro and the window. Everything under the switch hides while it is off. No buff dropdown: the macro picks per player.
- **Timer dropdowns** (Give Thanks' `DefineTimerSelect` and `DefinePraiseDelaySelect`, Wave's `DefineCooldownSelect`) each offer their own slice of the one standard list of times (`Data.PRAISE_COOLDOWN_CHOICES`, `SOURCE_COOLDOWN_CHOICES`, `MIN_DURATION_CHOICES`, `PRAISE_DELAY_CHOICES`, `WAVE_COOLDOWN_CHOICES`), labelled by `ns.FormatDuration`, with `L["ONCE_PER_SESSION"]` for Once per Session and, on Give Thanks' lists, `L["MENU_OFF"]` for 0. `get` shows `ns.NextStepUp` (Utilities): the stored value when listed, else the next step up, so an off-list value never shows as a shorter timer; the stored number is left alone until the player picks.
- **Example lines** go through the real builders: print through `ns.GetPrintPrefix` + `ns:BuildStrangerMessage` with `ns.SAMPLE_NAMES.MAGE` (matching the Arcane Intellect sample); whispers through `ns.SampleWhisper` (`CHAT_WHISPER_GET`, the player's `ChatTypeInfo.WHISPER` color), with `{rt1}` swapped for its texture by `ns.MarkerAsTexture`. Drive-By Buffs' Example names the live buffer in their class color (or the house Priest) and the buff and rank the macro would cast now. Its help text rides the switch's tooltip (`EnableDescription`), the rank paragraph only where `ns.EXPANSION <= 3`.
- **Whisper composer** (`ns.DefineWhisperComposer(args, spec, order)`, Options-Utilities), used by Give Thanks and Good News: Send Messages In; the message row (label, Star caption `ns.MARKER_TEXTURE`, box, `// TFTB` caption), repeated uncaptioned for each `spec.extraFields` box; the tokens line (plus `spec.tokensSuffix`); a red Too Long line once any filled box's `spec.fill` passes the chat ceiling in bytes (no live count, since AceConfig redraws only on save); Reset (the first box to its default; with extra boxes it empties those too, so it confirms); the Example, one line per filled box (`spec.build`), and Send Test to Me, a filled box at random as a real whisper picks (`spec.test`). Fills `order` through `order + 0.36`. The marker and sign-off are captions, not text in the box, because `SignOff` adds them.
- **Samples**: Give Thanks measures with `SAMPLE_BUFF_SPELL_ID` and `ns.SAMPLE_NAMES.MAGE`; Good News with `SAMPLE_GOOD_NEWS_SPELL_ID` (Power Infusion), the Mage, and `SAMPLE_SECONDS`, so its Example, Too Long and test all carry the duration clause.
- **Tracked Abilities** (`Options/Options-Good-News-Abilities.lua`): one full-width toggle per `ns.GetGoodNewsRows` row, inline groups per class (sorted by `LOCALIZED_CLASS_NAMES_MALE`, titled in class color) then Items; rows sorted by label. Labels come from `ns.GetGoodNewsRowLabel` (`labelItem` or the first item's client name, else the first spell's), so they are the game's own in every locale. Arg keys are `"row" .. watchedIds[1]`; `set` writes every watched ID of the row.
- **Reset Emotes** on each grid is a confirmed `execute` writing back that grid's `defaults` (Give Thanks' is a `README-Notes.md` exception). General ends with Good to Go's links (`ns.GOOD_TO_GO_LINKS`), another exception.

### Diagnostics

`Diagnostics/Diagnostics-Kit.lua` is the shared kit (panel, runner, Event Log, the shared reports, Validate Data); it loads first. Every TFTB part is in `Diagnostics/Manifests.lua`, as tables and builders the kit reads; the kit holds no TFTB edits.

- **Reports**: `ns.DIAGNOSTIC_REPORTS_OWN` at the bottom of Manifests, by tab, each entry `id`, `title`, `description`, `build`. The kit adds Saved Variables and Other Add-ons after the Settings ones, Locale Context and Game Names ahead of Message Length.
- **Settings tab**: Buff Reactions Context (`ns:BuildContextReport`, including the thank-yous held for combat's end via `ns.GetCombatThanksState`, on WoW Forever and Retail whether the after-combat check is due and has read your buffs, via `ns.IsCombatCatchUpPending` and `ns.AreKnownAurasRead`, and how this client learns who cured you, `DispelsLine`, with WoW Forever's cure spell count and watched debuffs via `ns.GetCureDebuffs`, which features are on and whether anything watches for buffs, whether the game is holding add-on chat back, `ChatLockdownText`, and the latest strangers' buffs reacted to, `RecentBuffsLine`), Wave to Friends Context (`ns:BuildWaveContextReport`, with the target's wave cooldown via `ns.IsWaveOnCooldown`), Good News Context (`ns:BuildGoodNewsContextReport`, which says where Good News isn't loaded: WoW Forever and Retail), Drive-By Buffs Macro Context (`ns:BuildBuffBackContextReport`: buffs on offer, each ticked and situational, the pick for the last buffer and what the macro casts with its rank, the last buffer's level and class, whom it aims at now, account macro slots, and whether the held macro equals `ns.GetBuffBackExpectedMacro`, with the body it should hold when not), Drive-By Buffs Context (`ns:BuildReturnFavorContextReport`: the feature's and the window's switches, closed for the session, on screen now (`ns.IsReturnFavorWindowShown`), keep time, Good to Go, combat, position, the Put Drive-By Buffs on Your Bars row and why it shows, Buffs to Offer, each held stranger via `ns.GetReturnFavorStrangers` with what they still lack, and how your target reads; read only, never prunes), Emote Extract (`ns:BuildEmoteReport`), Display Context (`ns:BuildDisplayContextReport`: screen and UI scale, the LibDBIcon button and its `minimap` hide flag, whether the menu loaded, is wired to the button and closes on Escape, and a dragged position link by link from `button.db` to `ns.db.profile.minimap` to the raw `TFTBDB` value). Probes read feature state through accessors (`ns.IsBuffTrackingReady`, `ns.GetPraiseCooldownState`, `ns.GetEmoteCatalog`, `ns.GetGoodNewsRows`, `ns.GetBuffBackChoices`, `ns.GetBuffBackTarget` and the like) so they show what the features act on.
- **Event Log intro**: `ns.DIAGNOSTIC_EVENT_EXAMPLES`, TFTB's own report examples, appended to the kit's.
- **Aura log lines**: `ns.DIAGNOSTIC_EVENT_EXCLUDE` drops both detection events (firehose; `UNIT_AURA`'s table can't print), and the feature code writes the decoded lines itself through the kit's `ns:LogEventNow`. It drops `SPELL_UPDATE_COOLDOWN` too, which only redraws swipes. Instead `ns:LogAuraApplied` logs every aura landing on you before any filter, with decoded flags and duration; `ns:LogAuraUpdate` (WoW Forever and Retail) logs each added helpful aura with the first gate that stopped it, or `read`; a `read` aura also carries its caster (`AuraCasterText`: GUID type, `self`, and group and friend flags where the aura names a unit, read the same way `ResolveAuraCaster` finds it) and its duration as Give Thanks reads it. A buff stopped in combat and caught up after isn't logged again. Your target's `UNIT_AURA` isn't logged.
- **Cure log lines**: `DISPEL` under `COMBAT_LOG_EVENT_UNFILTERED` (Classic Era and TBC Anniversary: spell, its name, source, the debuff cleared) from Buff-Tracking; `CURED` under `UNIT_AURA` (WoW Forever: the cure, caster, debuff type) from Dispels-Cures' `Match`.
- **Spellcast log lines**: `ns.DIAGNOSTIC_MESSAGE_EVENTS` gives each spellcast event its spell ID's position (`id`) and `correlates = IsCorrelatedSpell` (built from `ns.GetGoodNewsRows`' `spellIds`, so it can't drift from the lookup; rebuilt only if the rows table changes). A tracked cast logs in full; every other cast folds into a counter printed at the end. On WoW Forever `UNIT_SPELLCAST_SUCCEEDED` is Dispels & Cures' and fires for every nearby player, so its test is `IsCureSpell` (`ns.CURE_SPELLS`) there. On every flavor `UNIT_SPELLCAST_SUCCEEDED` also logs your cast from a window icon in full (`IsWindowCast`, by spell name against `ns.GetReturnFavorLastCast`). Core's tap logs before it runs the handler, so the noted cast is still there to match.
- **Revive log line**: Manifests wraps `ns.ClaimGoodNewsResurrect` at load, where it exists, to log `RESURRECT` (spell, dest GUID) under `COMBAT_LOG_EVENT_UNFILTERED` before handing on, since the combat log itself is excluded. A Jumper Cables SUCCEEDED with no RESURRECT after it revived nobody.
- **API rows** (`ns.DIAGNOSTIC_API_CHECKS`) are flavor-split: WoW Forever and Retail add the aura-caster and secret rows, the rest the combat-log rows; WoW Forever adds `UnitNameUnmodified`, the realm clients `GetNormalizedRealmName`. The macro calls (`GetMacroBody`, `PickupMacro`, `IsPlayerSpell`), both halves of the macro-cap read (`Constants.MacroConsts`, the two legacy globals) and the Drive-By Buffs macro's rank reads (`C_Spell.GetSpellLevelLearned`, `C_Spell.GetSpellSubtext`) are rows too. Good News adds its spell, item, group, `LOCALIZED_CLASS_NAMES_MALE` and `InChatMessagingLockdown` rows (the last two guarded). Its window adds `UnitCanAssist`, `C_AddOns.IsAddOnLoaded`, `RegisterStateDriver`, `C_Timer.NewTicker`, `C_Spell.GetSpellCooldown`, `C_Spell.IsSpellInRange`, `GetActionInfo` and `GetActionText`; the notices `UIErrorsFrame` and `IsMacClient` (both guarded); WoW Forever's Dispels & Cures `C_UnitAuras.GetDebuffDataByIndex`.
- **Game Names** (`ns.DIAGNOSTIC_NAME_LOOKUPS`): `ns.GAME_IDS` spells, the duration strings, `Data.EMOTES` plus Wave's default tokens, each Good News row by its panel label then every other item a row casts, each `ns.RETURN_BUFF_SPELLS` list by its first spell, each `ns.CURE_SPELLS` spell where the client has any, and each class heading.
- **Message Length** (`ns:BuildMessageLengthReport` over the local `MessageRows`; one `[OK]` / `[OVER]` line per row against its byte ceiling, builds strings only): each filled Give Thanks box with the sample spell, plus how long a buff link it can take; the Good News whisper (where loaded) with the longest link this client tracks (`LongestGoodNewsLink`) at `GOOD_NEWS_LONGEST_SECONDS`; each set Thank You whisper; each Thank You macro body; the Drive-By Buffs macro in its longest shape (`/cleartarget`, `/targetexact`, `/cast [help]`, which the window's icons share) at its longest for this character (longest buff name plus the longest rank text this character knows, where ranks exist).
- **Data sources** (`ns.DIAGNOSTIC_DATA_SOURCES`): `Game-IDs` (`GAME_IDS`, `THANK_YOU_MACRO_ICONS`, and `RETURN_BUFF_SPELLS` via `CollectReturnBuffIds`, one row per rank ID keyed `CLASS[n]` with its rank position and the list's Buff Duty marks (`RETURN_BUFF_TRAITS`), and on WoW Forever only `CURE_SPELLS` with the types each clears), `Emote-Groups` (`EMOTE_GROUP_BY_TOKEN`), `Good-News-Abilities` (`GOOD_NEWS_ABILITIES`, once as spells, once as items, via `CollectAbilityIds`).

## Files That Change Together

- **New event**: `ns.EVENT_NAMES` in `Features/Core.lua` (under the `ns.FLAVOR` check if one client lacks it); an `EVENT_NEEDS` entry there unless it is needed with every feature off, which also gives a fixed-unit event its units; handler via `ns.SetEventHandler`; an `ns.DIAGNOSTIC_EVENT_EXCLUDE` entry in Manifests for a firehose. Never another frame; Diagnostics' Event Registration reads the same list.
- **New work at combat end**: a nil-checked call to the feature's `ns.On...CombatEnd` in Core's `OnPlayerRegenEnabled`, never a second `PLAYER_REGEN_ENABLED` handler.
- **New work on a target or target-aura change**: a nil-checked call in Core's `OnTargetChanged`, never another `PLAYER_TARGET_CHANGED` or `UNIT_AURA` handler; work on your own auras goes through `ns.OnPlayerAura` (Buff-Tracking).
- **New work on a cast going off**: a nil-checked call in Core's `OnUnitSpellcastSucceeded`, never another `UNIT_SPELLCAST_SUCCEEDED` handler; the feature in that event's `EVENT_NEEDS` entry; its own test of whose cast it was, since WoW Forever hears every unit.
- **New setting**: `ns.DATABASE_DEFAULTS` key; options row; its locale keys in `enUS.lua` and every other Locales file; a row in the feature's menu flyout when players change it mid-session; a line in the feature's context report in `Diagnostics/Manifests.lua`.
- **New feature switch**: an `ns.FEATURES` row (Options-Utilities, or inserted by the feature's own panel file when only some TOCs load it; `apply` always, ending in `ns.SetFeatureOn(key, value)` where `key` is the feature's profile table; `gate` when some characters can't use it); that key in the `EVENT_NEEDS` entry of each event it needs, and in `ns.IsDetectingBuffs` if it acts on strangers' buffs; locale keys; `Kit.FeatureSwitch` + `Kit.HideAllExcept` on the feature's panel. General picks it up; the menu needs a `BLOCKS` entry and a `FLYOUTS` function in `Features/Minimap-Menu.lua` to show it.
- **New options panel**: `ns.OPTIONS_REGISTRY` key (`Data/Data.lua`); its `Build...Options`; `Kit.RegisterPanel` in `ns.RegisterOptionsPanels` at its tree position (a child passes its parent's key); a line in each TOC's Options block that loads its feature. `ns.RefreshSettings` notifies it from then on.
- **New Thank You button**: a `Data.THANK_YOU_BUTTONS` row (`macroName` leading with `- `, unique `command`, `singleEmote` unless it randomizes over `Data.EMOTES`); optionally a starting icon in each `Game-IDs-{Game}.lua` (an unused row's second field). Defaults, section, command, macro and Message Length row generate.
- **New Drive-By Buffs buff**: a rank list, lowest first, under its class in `ns.RETURN_BUFF_SPELLS` in each `Game-IDs-{Game}.lua` whose client has it (only IDs that client holds), with its Buff Duty marks (`covers` naming its single version's first ID, `situational`, `manaOnly`, `noCasters`, `exclusive`), plus a How We Got the Data note where it's unusual. Validate Data (with its marks) and Game Names pick it up, and the macro, the window, Buffs to Offer and the menu's flyout all read it. A class's Good News `AURA` rows join on their own, situational, so a buff already there needs nothing.
- **Drive-By Buffs' cast shape**: `MacroBody` (`Features/Buff-Back.lua`), `TargetMacro` and `CastAtTarget` (`Features/Return-Favor.lua`), and the macro's Message Length row in `Diagnostics/Manifests.lua` move together.
- **Renaming the Drive-By Buffs macro**: `Data.BUFF_BACK_MACRO`, plus a tagged rename bridge like `RenameOldMacro` so it stays on players' bars. Every string that names it takes it as `%s`.
- **New cure spell** (WoW Forever): `ns.CURE_SPELLS[spellId]` in `Data/Camelot/Game-IDs-Camelot.lua` with the debuff types it clears; the other folders keep `{}`. Validate Data, Game Names and the log filter pick it up.
- **New curated emote**: `Data.EMOTES` (token, never the command; confirm in Emote Extract on every TOC'd client); every `Emote-Groups-{Game}.lua` unless Text; release notes, since it appears ticked in every profile that never saved that key.
- **New emote grid**: `ns.DefineEmoteGrid` with a unique `id`, its own `key` / `defaults` / `registry` / `width`, in an args table no other grid shares.
- **New Wave greeting tier or list**: `PickGreeting` in `Features/Wave-To-Friends.lua`; `ns.DATABASE_DEFAULTS.profile.wave`; a tab in `Options/Options-Wave-To-Friends.lua`; the `wave` flyout; `WaveTargetLines` and `ns:BuildWaveContextReport` in Manifests.
- **New feature file**: every TOC that loads the feature, in load order (a Good News file goes in all but `TFTB_Camelot.toc` and `TFTB_Mainline.toc`, and shared code nil-checks its `ns` functions). Files that cache an `ns` function or table into a local at load (`local GetColor = ns.GetColor`; `local Kit = ns.MenuKit`; `Buff-Tracking.lua`'s `ns.HandleStrangersBuff`) must load after the file that defines it.
- **New global API call**: `.luacheckrc` `read_globals`; a row in `ns.DIAGNOSTIC_API_CHECKS` (flavor-split block when only one flavor has it).
- **New data table**: all seven `Data/{Game}/` folders (empty table where a flavor has no rows; Discovery guard pair in `Vanilla/` and `Discovery/`; a How We Got the Data block); each TOC's Data block with the other flavor files, after `Data/Data.lua` and ahead of `Data/Message-Languages.lua` and `Data/Default-Settings.lua`; a `ns.DIAGNOSTIC_DATA_SOURCES` row.
- **New sent-message language**: a `Data.MESSAGE_LANGUAGES` row (locale code, the language's own name, `giveThanks`, `goodNews`, and `goodNewsFor` with its `|4` plural). The dropdown, the menu's language flyout, Reset and the fallback pick it up.
- **New sent-message field** (another composer's default): a key in every `Data.MESSAGE_LANGUAGES` row; a `ns.GetDefault...Whisper` getter in `Data/Message-Languages.lua`; the `ns.DATABASE_DEFAULTS` default built from it; a `LANGUAGE_DEFAULTS` entry in Options-Utilities so Send Messages In swaps it; a `ns.DefineWhisperComposer` call with its `spec`; a Message Length row in Manifests.
- **New Good News ability**: a row in each `Good-News-Abilities-{Game}.lua` whose client has it, every rank as its own trigger. The lookup, panel, the menu's `goodNews` flyout, log filter, Game Names, Validate Data and (for a class `AURA` row) Drive-By Buffs all read the rows. A cast whose ID differs from its aura needs `aura` on an `AURA` trigger; one with no aura is `CAST`; one that can fail is `RESURRECT` and never goes in the Camelot or Mainline file.
- **New timer setting**: its slice of the standard list in `Data/Data.lua` (steps from that list only); its default on that slice in `ns.DATABASE_DEFAULTS`; a dropdown whose `get` reads `ns.NextStepUp`; the menu's row and flyout reading the same way; a row in the timers migration's list if saved values must move.
- **Drive-By Buffs keep time**: `Data.RETURN_FAVOR_SECONDS_CHOICES` and `returnFavor.seconds`'s default move together; the same value times the window's list and how long the macro stays aimed at the last buffer (`Live`, Buff-Back).
- **Good News' duration cap**: `GOOD_NEWS_MAX_SECONDS` (`Features/Announcements.lua`) and `GOOD_NEWS_LONGEST_SECONDS` (`Diagnostics/Manifests.lua`, one under it) move together.
- **New context report**: builder and an `ns.DIAGNOSTIC_REPORTS_OWN.settings` entry (`id`, `title`, `description`, `build`), both in `Manifests.lua`; a read-only accessor in the feature file for any state the report needs.

## Saved Variables

- `TFTBDB`: the one SavedVariables table (`ns.SAVED_VARIABLES_NAME`), AceDB-3.0.
- **Simple model** (`AceDB:New("TFTBDB", ns.DATABASE_DEFAULTS, true)`): one shared `Default` profile holds every setting: Give Thanks' three whisper boxes, Good News' text and ticked abilities, Wave to Friends' Custom List and guilds, the Drive-By Buffs switch, its window's switch, keep time, Show Macro Reminder and place, the Get Good to Go window's place, and the mini-map button's place and switch. **Reset Profile** puts all of that back to install defaults, so it empties the Custom List and guild list, re-ticks every Good News ability, shows the mini-map button and the window at their default places, and turns Drive-By Buffs off; `ns:ApplyProfile` then deletes its macro and any Thank You 2–5 macros, and `ns.ApplyReturnFavorProfile` moves the window.
- **Outside the profile**: `global.ignoredBuffs` (All Characters) and, per character, `char.ignoredBuffs`, `char.buffBackSpell`, `char.buffBackTarget`, `char.buffBackTargetLevel`, `char.buffBackTargetClass`, `char.buffBackTargetGUID` and `char.returnFavorBuffs` (a `README-Notes.md` exception to the model rule), plus `char.classToken`. Reset Profile and profile switches never touch them.
- **In memory only**: the window's held strangers, its `closedForSession`, and the macro's `buffedAt`, so after a `/reload` the window may show again but holds no one, and the macro casts on your target although `char.buffBackTarget` is still saved.
- **Init order** (`InitializeDatabase`): `MigrateMessageLanguage`, `AceDB:New`, `PruneOtherClientCharacters`, the `messageLanguageMigrated` stamp, the timers migration, `classToken`, then the `ApplyProfile` callbacks.
- **Default seeding**: `GetDefaultEmoteSettings(enabled)` builds `strangers.emotes` and `slash.emotes` with every `Data.EMOTES` token true; buttons 2 and up are generated off. Wave's `friendEmotes` / `guildEmotes` default to their own sets. All are settings maps, no seeded flag: a new default token appears ticked wherever the key was never saved. An unticked default is stored `false` (`model.SetChecked`), never nil. Good News' `watched` starts empty and reads absent as ticked, so a new ability row arrives ticked; an untick is stored `false` under every watched ID of the row. `char.returnFavorBuffs` starts empty and reads absent as ticked unless the buff is situational, so a new buff arrives by its mark.
- **Whisper text defaults** (`strangers.whisperMessage`, `goodNews.whisperMessage`) are built in English (`Data.DEFAULT_MESSAGE_LANGUAGE`) at load, whatever `messageLanguage` holds. `whisperMessage2` and `whisperMessage3` start empty.

### Migration Chain

1. `MIGRATION (remove after 2027-02-11)`, `MigrateMessageLanguage` (Core): before `AceDB:New`, on the raw `TFTBDB`, every profile with whispers on and no `messageLanguage` gets the client's locale (when TFTB lists it and it isn't English), and the default text in it where none was saved. Stamped `sv.messageLanguageMigrated` once per account, fresh installs included, so a later pick of English sticks. Touches only `strangers`.
2. `MIGRATION (remove after 2027-02-03)`, `InitializeDatabase`: in every profile, each saved timer (`strangers.praiseCooldown`, `cooldown`, `minBuffDuration`, `praiseDelay`, `wave.cooldown`) moves to `ns.NextStepUp` of its new list, so the stored value matches what the dropdown shows. A timer left at its default isn't saved and takes the new default.
3. `MIGRATION (remove after 2027-01-31)`, `RenameOldMacro` (Buff-Back), a macro rather than saved data: at the top of every `ns.ReconcileBuffBack`, the account's `OLD_MACRO` is renamed to `Data.BUFF_BACK_MACRO` in place, so it stays on players' bars; a spare beside the new name, or a per-character copy, is deleted. Removing it leaves the plain lookup by name.

## Pitfalls & Why

- **Registering the combat log on WoW Forever or Retail**: `ADDON_ACTION_FORBIDDEN`, uncatchable by `pcall`. Core picks `UNIT_AURA` on Camelot and Mainline.
- **Testing a secret value on WoW Forever or Retail**: comparing, concatenating or sending one errors. Every value from an aura, unit, friend lookup or `PerformEmote` passes `ns.IsPlain` first; `ns.AreAurasSecret` / `ns.IsUnitIdentitySecret` are asked before reads that can go secret. `UnitInRange` answers strangers with secrets even out of combat.
- **Calling Good News code on WoW Forever or Retail**: `Good-News.lua` and its panels aren't loaded there, so `ns.ClaimGoodNewsResurrect`, `ns.BuildGoodNewsOptions` and the Good News `ns.FEATURES` row are nil. Test before calling. `Good-News-Abilities.lua` must stay in every TOC: Drive-By Buffs reads `ns.GetGoodNewsRows`.
- **Four names for one feature**: players see only Drive-By Buffs. The macro's code, saved keys and Diagnostics builder say Buff Back (`Buff-Back.lua`, `profile.buffBack`, `char.buffBack*`, `Data.BUFF_BACK_MACRO`); its data, panel and strings say Return Buff (`ns.RETURN_BUFF_SPELLS`, `Options-Return-Buff.lua`, the `ReturnBuff` registry key, `RETURN_BUFF_*`); the window, Buffs to Offer and the feature's setter say Return Favor (`Return-Favor*.lua`, `profile.returnFavor`, `char.returnFavorBuffs`, `ns.SetReturnFavorOn`, `RETURN_FAVOR_*`). Search all four.
- **Writing a feature's `enabled` straight to the profile**: its events stay as they were, so it looks on and hears nothing, or off and still runs. Go through `ns.SetFeatureOn`, or for Drive-By Buffs `ns.SetReturnFavorOn`, which the bare setter would leave with its macro on the bars and its window up.
- **`%s`, `%S` or `string.lower` on a name or message**: they work on bytes and can damage an accented, Korean or Chinese letter on some computers. Use `ns.TrimText`, `ns.CollapseSpaces` and `ns.LowerAscii`, or a plain ASCII class such as `[ \t\r\n]`.
- **A longer Drive-By Buffs macro name**: `Data.BUFF_BACK_MACRO` is already at the 16 characters the game takes.
- **Reusing a macro's index after renaming it**: the game sorts macros by name, so it can move. `RenameOldMacro` returns `EditMacro`'s new one.
- **Editing a macro in combat**: the game refuses. The Drive-By Buffs macro defers through `pending` and `PLAYER_REGEN_ENABLED`; the Thank You macros skip and catch up at the next reconcile.
- **`[target=Name]` in the Drive-By Buffs macro**: resolves only a party or raid member, never a stranger. The body uses `/cleartarget`, `/targetexact`, `/cast [help]`.
- **`/targetexact` without `/cleartarget`**: a miss leaves your old target, so the cast lands on them or on you. Clearing first makes `[help]` stop the cast instead; the macro and the window's icons both do it.
- **Deleting the Drive-By Buffs macro on a class with no buff**: it is account-wide, so that would pull it off every character's bars. `ns.ReconcileBuffBack` leaves it as the last character wrote it; only switching off deletes it.
- **Offering a buff twice under one name**: the macro casts by name, so two entries named alike would cast the same thing. `ns.GetBuffBackChoices` keeps one entry per name.
- **Rank text off Wrath and earlier**: later clients have no ranks. `ns.GetBuffBackRank` returns the plain spell unless `ns.EXPANSION <= 3` (WoW Forever counts as 1).
- **`PerformEmote(token, nil)`**: emotes at your current target, not at nobody. `ns:DoRandomEmote` / `ns:DoEmoteToken` refuse a nil target.
- **Directing an emote at `Name-Realm`**: the client never resolves it. `ResolveEmoteTarget` strips the realm.
- **Falling to the name while a nameplate holds the buffer**: on WoW Forever the short name can fail to resolve and the emote goes out undirected. `ResolveEmoteTarget` scans the nameplates before the name.
- **Reading `Data.MAX_GLOBAL_MACROS` at file scope**: it looks like a Data constant but is set in `Features/Utilities.lua`, after every Data file loads, because it reads the client's macro constants. Read it at call time.
- **A flavor's `Game-IDs-{Game}.lua` without `ns.RETURN_BUFF_SPELLS`**: `ns.GetBuffBackChoices` indexes it unguarded. Every folder defines it, `{}` at least.
- **Whispering a pet**: bounces with "No player named...". `IsPlayerGUID` guards every credited source.
- **Native spell links in chat**: Classic's lack `:0` and get stripped. Use `ns.GetSpellLink`.
- **Client duration strings in chat**: the `|4` escape gets the line rejected. Go through `ns.FormatDuration`.
- **Testing a buff duration for truthiness**: a live buff with no timer reports 0. `ns.GetBuffDuration` returns nil only when absent.
- **Leaving an unticked default emote nil**: AceDB refills it next login. Store `false`.
- **One AceConfig toggle per emote**: froze the panel on every click. Keep the emote checklist widget.
- **A bare custom widget type name**: AceGUI's widget registry is shared by every add-on, and `RegisterWidgetType` ignores a same-named type unless its version is higher, so another add-on's widget could draw TFTB's controls. The emote checklist's type is built from `ADDON_NAME`; a new one follows suit.
- **Two emote grids in one args table**: `ns.DefineEmoteGrid` writes fixed arg keys (`emoteGridDesc`, `emoteGrid_<group>`, `emoteGridReset`), so the second overwrites the first. Wave puts each grid in its own tab.
- **Reusing a grid ID**: `models[gridId]` is overwritten and the first grid's widgets draw the second's settings.
- **Hiding Wave's tabs instead of omitting them**: AceConfigDialog still draws the empty bordered tab frame, because it reads a child group's `hidden` against the parent's path. `ns.BuildWaveToFriendsOptions` leaves them out while off; it is rebuilt every repaint, so they return on the switch.
- **A Custom List None returning nil**: nil falls through to Friends and Guilds and waves anyway. `PickGreeting` returns `""`, a match that plays nothing.
- **Once per Session as a duration**: Wave stores it as setting `0`; `SetCooldown` turns it into `math.huge`. Treating 0 as zero seconds would wave on every mouseover. `ns.NextStepUp` returns a listed value as it is, so 0 shows as Once per Session in the panel and the menu.
- **Give Thanks' Once per Session is `Data.ONCE_PER_SESSION`, not 0**: 0 is Off on its lists, so it can't borrow Wave's 0. `TryPraise` turns it into `math.huge`; a timer read that treats it as seconds would praise on every buff.
- **`UPDATE_MOUSEOVER_UNIT` from unit frames**: fires for raid frames and nameplates too. `ns.IsMouseOverWorld` keeps waves to the 3D world.
- **Reading a Forever surname with `UnitName`**: can return the first name alone, so a `first last` entry never matches. `UnitKeys` tries `UnitNameUnmodified` first.
- **Comparing realms as typed**: the client drops spaces, hyphens and apostrophes. `NormalizeRealm` folds both sides.
- **Writing another character's Ignored Buffs through `ns.db.char`**: that is the current character only. Go through `ns.GetIgnoredBuffsForScope`, which reaches `ns.db.sv.char` for the rest.
- **Keying tree groups by position**: the tree remembers the selection by arg key, so a shifting index reselects a different character. Key by scope.
- **A saved timer value off its list**: AceConfig draws an empty dropdown. `ns.NextStepUp` (panels and menu) shows the next step up, never a shorter timer, without rewriting the stored value.
- **Nesting a sub-panel by title**: `AddToBlizOptions` can't find a non-top-level parent by name. Pass the parent's registry key to `Kit.RegisterPanel`, which resolves the captured category ID.
- **A second `PLAYER_REGEN_ENABLED` handler**: `ns.SetEventHandler` keeps one handler per event, so a feature attaching its own replaces Core's `OnPlayerRegenEnabled` and silently drops the Drive-By Buffs macro's and window's replay, the aura catch-up and the held praise. Add a nil-checked call there instead.
- **Catching up auras before the first full read**: every buff already on you would read as landed in the fight and be thanked. `CatchUpCombatAuras` does nothing until `knownAurasRead`.
- **Praising a held buff without re-checking**: a buff can be ignored, switched off or worn off before the fight ends. `ns.FlushCombatThanks` re-checks the switch, Ignored Buffs and the buff on you; the cooldowns are spent only then, in `TryPraise`.
- **Welcome on `PLAYER_ENTERING_WORLD`**: refires every loading screen. `welcomeMessageShown` holds it to once.
- **Stale safety timers**: an earlier timer could end a newer pause. `safetyToken` prevents it.
- **Hoisting the macro count**: enabling several buttons on a nearly full list would overshoot. `ReconcileMacros` re-reads `GetNumMacros()` per macro.
- **LibDBIcon's `SetButtonIcon` on WoW Forever and Mainline**: it runs `ResetButtonIcon`, which calls `icon:UpdateCoord()` and errors when another add-on has replaced the button's icon. `ns:RegisterMinimapButton` sizes and masks the icon directly.
- **Extra whisper boxes and the language switch**: Send Messages In's swap reads `whisperMessage` only, so boxes 2 and 3 keep whatever language they were typed in. Reset, the Example and Send Test to Me cover all three.
- **`{spell}`, `{name}` and `{seconds}` in `Data.MESSAGE_LANGUAGES`**: gsub tokens, not format codes; translations must keep them verbatim. The whisper ceiling is bytes, so test overflow in ruRU.
- **Default whisper text in a Locales file**: only the client's own file loads, so an English client sending German would have no German text. Defaults for sent messages go in `Data.MESSAGE_LANGUAGES`.
- **A plain unit word after `{seconds}` in `goodNewsFor`**: reads "1 Seconds". Write it as `|4one:many;` (three forms for ruRU); `GoodNewsAbility` resolves it through `ResolvePlurals`, since `SendChatMessage` rejects a raw `|4`.
- **Keying Good News by the aura ID**: the spellcast events carry the cast ID, which differs from the aura on rows like Misdirection. `castLookup` is keyed by cast; the checkbox is saved under the watched (aura) ID.
- **Saving one rank's checkbox**: the other ranks still read ticked. The toggle's `set` writes every `watchedIds` entry.
- **Announcing Jumper Cables on SUCCEEDED**: the cast succeeds whether or not the target revives. `RESURRECT` casts stay parked until `ns.ClaimGoodNewsResurrect`; `Sweep` runs first there so a failed jolt's stale record can't be claimed by a later revive.
- **A `RESURRECT` row on WoW Forever or Retail**: its combat log is closed to add-ons, so the whisper would never release. `BuildLookup` drops such rows on Camelot and Mainline, and neither file lists one.
- **Caching `ns.ClaimGoodNewsResurrect` in a local**: Manifests replaces it at load with a logging wrapper, so Buff-Tracking reads it through `ns` at call time; a cached copy would bypass the RESURRECT log line.
- **Reading the duration at SUCCEEDED**: the aura hasn't landed yet. `Announce` waits `AURA_SETTLE` and re-checks `ns.UnitHasGUID`, since `target` or `mouseover` may name someone else by then.
- **Guessing a recipient from the cast's target name**: `UNIT_SPELLCAST_SENT` gives a name, no unit or GUID, and nothing proves a bare name isn't a pet (a whisper to one bounces). `ResolveUnitByName` must find a held unit with a `Player-` GUID or the cast is dropped.
- **Sending each Good News whisper at once**: a run of casts trips the server's chat squelch. `QueueWhisper` spaces them `WHISPER_GAP` apart.
- **A stale or unknown `goodNews.scope`**: anything but `"ALWAYS"` reads as `GROUP`, in the feature and the dropdown's `get`, so a bad value whispers fewer people and never shows blank.
- **Good News text on a profile already set to another language**: `goodNews.whisperMessage` defaults to the English text, and `ns.SetMessageLanguage` swaps only text equal to the current language's default, so such a profile shows and sends English until Reset. `MigrateMessageLanguage` covers Give Thanks only.
- **A second `UNIT_AURA` handler**: Core owns it for both your target and you; attaching another replaces Core's and kills buff detection on WoW Forever and Retail plus the macro's and window's target follow. Route through `OnTargetChanged` or `ns.OnPlayerAura`.
- **A second `UNIT_SPELLCAST_SUCCEEDED` handler**: Core owns it for Good News, Dispels & Cures and the Drive-By Buffs window; attaching another from a feature file cuts all three off. Add a call in `OnUnitSpellcastSucceeded`.
- **Counting each `UNIT_SPELLCAST_SUCCEEDED` on WoW Forever as one cast**: it is registered for every unit, so one cast fires once per token that shows the caster. `seenCasts` dedupes by castGUID.
- **A debuff running out read as cured**: Dispels & Cures skips a removal within `EXPIRY_SLACK` of its own end.
- **Changing the window's secure icons in combat**: attributes, place, size and visibility are protected. The window hides by state driver at combat start and never redraws until it ends; the anchor's height (the Options line) changes out of combat only.
- **Comparing the window's rows by cast text**: a player moving between your target's row and a stranger's keeps the same cast text but needs the other macro, so an unchanged `Signature` would leave the icon with the wrong one. It compares `macrotext`.
- **Waiting to see a stranger's buff land**: with no unit token nothing shows it, so their icon would stay until time ran out. `ns.OnReturnFavorCastSucceeded` marks it from your own cast instead.
- **Registering the icons for `"AnyUp"` alone**: the secure template acts on whichever half `ActionButtonUseKeyDown` names, so the button is dead for key-down casters. Register both halves; the right-click dismiss answers the up half only.
- **Reading a buff's marks before `ns.GetBuffBackChoices` has run**: `traitsByChoice` and `familyIds` are filled there, so `ns.IsBuffSituational`, `ns.BuffSuitsClass` and `ns.UnitHasBuff` read every buff as unmarked. Every caller asks for the choices first.
- **The window and Good to Go's Buff Duty both listing a stranger**: `ns.IsGoodToGoListingFavors` steps the window aside. It reads Good to Go's raw saved table, where an unsaved key means its default, on.
