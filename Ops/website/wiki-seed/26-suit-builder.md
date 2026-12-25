# Suit Builder
The **Suit Builder** (the **Suit Builder** tab at the top of the website, or [/suit](/suit)) has two parts:
- **Suit search** finds the best suit of armor, underclothes and jewelry for the slots and spells you choose.
- **Item search** lists your items in a sortable table, like a spreadsheet.

Sign in first: it's the same sign-in as the wiki and the Market. First time? See [[Website account]] (it takes a minute).

## Where to look
At the top, tick where items can come from:
- **My mule**: your own [[My Mule]] (always available).
- **Mules you're a guest of**: any mule whose owner added one of your characters with `/mule storage add`.
- **My characters**: everything your characters wear and carry in their packs and side packs, as of each character's last login or logout. Results say where it is, for example "on Az (worn)".
- **My house storage chests**: the storage chests of houses your characters own, as of the last time each chest was closed.
- **Items for sale on the Market**: every active [[Market]] listing, with its price and a link to buy it.

When two items are otherwise equal, the Suit search uses your own (mule, characters, chests) first, then guest mules, then the Market.

Next to the tabs, **Show** picks which spells are listed on items and in the spell picker: **cantrips only** (Minor, Major, Epic and Legendary) or **cantrips and all spells**. Your browser remembers the choice.

## Suit search
1. **Start from a template**: Heavy, Light, Finesse, Two Handed, Dual Wield, Missile, War, Void, Life or Tinker (crafting). It ticks every slot and adds the cantrips for that build: the attributes, the three defenses (Invulnerability, Impregnability, Magic Resistance) and the build's skills. **Add: the seven wards** adds the wards on top of what you have.
2. **Slots to fill**: laid out like a paperdoll (jewelry and arms on the left, the body down the middle, cloak, underclothes and the right-hand jewelry on the right). Untick the slots you already have covered. Only items that fit entirely in the ticked slots are used, so a hauberk needs chest, upper arms and lower arms ticked, unless it's used as a reduced chest piece (tailoring reductions, below).
3. **Spells you need**: for each spell, the lowest level you'll accept (Minor, Major, Epic or Legendary) and whether it's **Must have** or **Nice to have**. The **Set all** row changes every spell at once. Add any other spell your items have from the list at the bottom.
4. **Extras**: armor sets, tailoring reductions, Impenetrability, how much armor level matters, ratings and the character (see *Extras* below).
5. **Item filters** (optional, items that fail them are never used): minimum base armor level for body pieces and for extremities, a wield level range, the most arcane lore an item may need, the highest value an item may have, a workmanship range, how many Legendary (or Epic or better) spells each item must have, minimum offensive, defensive or total ratings, and a name or spell pattern.
6. Press **Find suits**. You get up to five suits, best first, each shown on a paperdoll with the item in every slot (**Show suits as** switches to a plain list; your browser remembers the choice). A piece that covers several slots shows in its first slot, and the others point back to it. Every spell you asked for is marked as met, short (a lower level than you wanted) or missing. Each suit shows its armor level, set pieces, ratings, Impenetrability coverage and how many of your spells are Legendary, Epic or Major.

### Extras
- **Armor sets**: up to two, each with how many pieces (for example 5 of one set and 4 of another). Tick "body armor only from these sets" to leave out other sets' armor.
- **Tailoring reductions** (on by default): a multi-slot loot armor piece can be used in any single slot it can be tailored down to, following the game's reduction kits. Sleeves can be upper or lower arms; leggings upper or lower legs; a girth-and-leggings piece abdomen, upper or lower legs; anything with a chest becomes a chest piece. It's marked "tailor-reduce to this" in the results. Only loot armor (with workmanship) can be reduced.
- **Armor made of**: Metal, Leather and hide, Cloth, Other (pieces with no material). Untick the ones you don't want, for example only Metal for a metal suit. It applies to armor pieces only; underclothes and jewelry aren't affected. The Item search has a **Material** filter too.
- **Covenant and Olthoi armor**: **leave out** (the default; it drops Covenant armor and the plain Olthoi armor that rolls like it, but not the Amuli, Celdon, Koujia or Alduressa kinds of Olthoi armor), **allow**, or **Covenant armor only** (every armor slot is a Covenant piece; underclothes and jewelry are picked as usual). The Item search has the same choice: show, hide or Covenant only.
- **Impenetrability**: on each armor piece and on each underclothes piece, doesn't matter, prefer or require, with the lowest level you'll accept. It counts per piece because it raises that piece's own armor level.
- **Armor level**: doesn't matter, tie-breaker or important.
- **Ratings** to collect (damage, crit damage, resists and so on).
- **Character**: items above its level are skipped unless you tick "ignore level requirements". You can also skip attuned items.

On any item in a result, 🔒 always uses that item and 🚫 never uses it; search again after. **Copy as text** copies a suit for Discord or notes.

The search runs in your browser. It stops after 20 seconds and shows the best suits found so far; the line under the button says so. With a very big mule, tick fewer slots, lock items you know you want (🔒) or untick places to look so it can check every combination.

## Taking a suit out of your mule
Press **Save for /mule suit** on a suit to get a short code. In game, open the mule and:
- `/mule suit CODE` shows only that suit's items in the mule window, so you can buy them out. Reopen the mule to see everything again.
- `/mule suit CODE take` moves every item of the suit into the pack of the character you're on (for example your [[Tinker characters|Tinker]]) in one go. It's refused if they don't all fit.

Both work on a mule you're a guest of too. Market items aren't part of a saved suit (buy them first), and neither are items already on your characters or in your house chests (the results say where they are).

## Item search
The **Item search** tab lists every item in the places you ticked, not just armor and jewelry, with its type, slots, set, armor level, wield level, arcane lore, workmanship, Legendary and Epic counts, ratings, damage, imbue, value and where it is.
- **Hover over an item's name** to see its full stats, laid out like the in-game ID panel.
- **Filter** by name or spells (a regular expression: `legendary.*legendary` finds items with two Legendaries), type (Underclothes is its own type: shirts and pants), slot, set, imbue, armor level and wield level ranges, arcane lore and value at most, a workmanship range, Legendary and Epic counts, and ratings. **Clear filters** resets them.
- **Sort** by clicking a column heading; click again to reverse.
- **Download as CSV** saves the filtered list for Excel or Google Sheets.
- 🔒 and 🚫 on an armor or jewelry row lock or exclude it in the Suit search.

It shows the first 500 matches; narrow the filters to see the rest.

## Cleaning out your mule
**Find items in my mule that another of my items beats** lists every item you have a strictly better copy of: same equip slots, every spell at the same level or better, armor level and ratings at least as high, the same armor set (or none) and no higher level requirement. Save the list, then in game open your mule and use `/mule suit CODE` to look at them, or `/mule purge suit:CODE` to remove them (with the usual warning and 7-day undo, see [[My Mule]]).

## Good to know
- An item the game server hasn't read yet can't be used: summon your mule, log the character in and out, or open and close the house chest once, then reload the page.

See also [[My Mule]], [[Market]], [[Player commands]].
