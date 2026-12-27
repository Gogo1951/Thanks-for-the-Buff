# Thanks for the Buff // Notes

> Where Thanks for the Buff departs from the Gogo1951 add-on Style Guide, kept so no review raises it again.

## Exceptions

### README Features lists every headline feature

- **Departs from:** README Creation Rules → Features, "Restating the pitch as a bullet."
- **Instead:** Features keeps a bullet for every headline feature, including the ones the pitch already names.
- **Why:** Each headline feature is its own reason to install, and a reader skimming Features should see every one.

### In-game name carries the Short Name

- **Departs from:** ADD-ON NAMES, Full Name in "the TOC `## Title`; the Options category and root panel".
- **Instead:** Every place the guide shows the Full Name in game reads `Thanks for the Buff (TFTB)`.
- **Why:** Players know the add-on by both names, so the title they see in game carries both.

### Prints open with the Short Name

- **Departs from:** MESSAGES, "Every print leads with the Full Name".
- **Instead:** Every print to the player opens `TFTB //`.
- **Why:** Buff print-outs are frequent, and a short brand keeps each line compact in chat.

### Main panel ends with Good to Go links

- **Departs from:** OPTIONS PANEL → Main Page Layout, "The root panel ends at /Commands."
- **Instead:** A Looking for Other Features? section, with Good to Go's CurseForge and Wago links, follows /Commands at the bottom of the General panel.
- **Why:** Players who open the main panel looking for a feature that moved need to find where it went.

### Shares the Star marker with Good to Go

- **Departs from:** MESSAGES → Target Marker, "so two add-ons never collide."
- **Instead:** Sent messages carry the Star marker (`{rt1}`), which Good to Go also uses.
- **Why:** Good to Go carries on features that moved out of Thanks for the Buff, so the two sister add-ons share one marker.

### Thank You Button whispers go out unbranded

- **Departs from:** MESSAGES, "every sent message trails with the Short Name".
- **Instead:** A Thank You Button whisper sends the player's own text exactly as typed, with no target marker and no Short Name.
- **Why:** The player writes it and sends it with their own key press, so it speaks in their voice, not the add-on's.

### Thank You Button whispers skip the composer

- **Departs from:** MESSAGES → Editable Messages, "Send Messages In" and "On the panel, the composer".
- **Instead:** A Thank You Button whisper keeps a plain box with Reset and an Example line, and its default text comes from the client's own locale.
- **Why:** The player types it and sends it with their own key press, so it is written in whatever language they choose, not one the add-on picks.

### Ignored Buffs match one spell ID

- **Departs from:** COMPATIBILITY → Game Mechanics, "a check for a buff matches every rank's ID".
- **Instead:** Each Ignored Buffs entry ignores only the exact spell ID added, from the player's own buffs or typed in.
- **Why:** Rank names differ within some locales, so no name match covers every rank, and a player can add each rank's ID by hand.

### Per-character Ignored Buffs and Buff Back on a shared profile

- **Departs from:** SAVED VARIABLES → The Two Models, "an add-on uses Per-Character if and only if it stores something that genuinely differs from character to character".
- **Instead:** Every setting rides the one shared profile, and only each character's own Ignored Buffs list, Buff Back buff and target, and the Drive-By Buffs window's Buffs to Offer are kept per character.
- **Why:** A player who wants different settings switches profiles, while a buff worth ignoring belongs to the character who keeps receiving it, and each class has its own buffs to cast back and offer.

### Optional macros start off

- **Departs from:** DATA → Default-Settings.lua, "A macro the add-on writes starts on, never off."
- **Instead:** Only Thank You Button 1's macro starts on; the Drive-By Buffs macro and Thank You Buttons 2 to 5 start off until the player turns each one on.
- **Why:** These macros either need the player's own setup before they do anything or rewrite themselves on their own, so each is made only when the player asks for it.

## Rejected Ideas

- **Thank players who resurrect you.** Declined: not needed.
- **Add your current target to Wave to Friends from Options.** Declined: the Options Interface covers most of the screen, so targeting someone while it's open isn't practical.
- **List the /thankyou commands in Options**, under /Commands or on each Thank You Button. Kept as is on the UX Review wireframe.
- **Wave Back**, waving back at a friend, guildmate or anyone who waves at you. Kept as is on the UX Review wireframe.
- **Players Give Thanks skips**, an Ignored Players page or a Skip My Guild switch. Kept as is on the UX Review wireframe.
- **An Example line under Wave to Friends' emote lists.** Kept as is on the UX Review wireframe.
- **A Thank You Button section in the mini-map menu.** Declined: the menu has no Thank You Button section.
- **Buff totals**, lifetime counts of buffs received in the Give Thanks menu or a print at each milestone. Kept as is on the UX Review wireframe.
- **Three Good News messages, one picked at random.** Kept as is on the UX Review wireframe.
- **A "Group, Friends and Guild" choice for who gets Good News.** Kept as is on the UX Review wireframe.
- **Gifts**, thanking strangers who trade you something for nothing. Kept as is on the UX Review wireframe.
- **Not in Town**, holding back the Give Thanks whisper or emote while you're resting. Kept as is on the UX Review wireframe.
- **A Thank You Button that thanks your whole group.** Kept as is on the UX Review wireframe.
- **An emote when you buff someone back** with Drive-By Buffs. Kept as is on the UX Review wireframe.

## Tabled

- **Buff Duty on Retail**, building its Retail spell data. ([#42](https://github.com/Gogo1951/Thanks-for-the-Buff/issues/42))
