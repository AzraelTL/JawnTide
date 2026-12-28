# Player commands
Commands added on JawnTide on top of the normal ACE ones.

| Command | What it does |
|---|---|
| `/bank` or `/b` | Your account bank. See [[Bank]] |
| `/top bank` | The 25 richest banks (add `trophies` or `luminance` for those). See [[Bank]] |
| `/lhs` and `/lhr` | Luminance you sent / received through the bank in the last 7 days. See [[Bank]] |
| `/mule` | Your account mule. See [[My Mule]] |
| `/mule search TEXT` | Show only the items in your open mule whose name, spells, set or ratings match, e.g. `/mule search shield`. Also takes filter words such as `skill:2h wield:420` or `slot:head cd>=2`; `/mule search help` lists them. See [[My Mule]] |
| `/find NAME` | Search every mule, character (worn, pack, side packs) and house storage chest on every game account on your website login, e.g. `/find blazing heart`. Add your accounts at [My accounts](/accounts). See [[Website account]] |
| `/find bank` | Show the bank balances of every account on your website login |
| `/coords` | Posts where you are in allegiance chat, as a line from you: "I am at 86.9S, 80.4W". Once every 5 seconds. In a dungeon it says so, since there are no map coordinates there |
| `/mule take NUMBER FILTER` | Take up to that many matching items out of your open mule at once, e.g. `/mule take 50 type:salvage material:iron`. The filter is the same as `/mule search`. See [[My Mule]] |
| `/mule page N` | Show page N of a big mule (the window lists one page at a time; the Next page / Previous page entries in the list do the same). See [[My Mule]] |
| `/mule comps on` | Show only spell components in your open mule, for restocking metas; `/mule comps off` shows everything again. See [[My Mule]] |
| `/market 5 mmd` | List the item you last identified in your open My Mule on the [[Market]]: `/market 5 mmd`, `/market 500 pkt`, or both (`/market 5 mmd 500 pkt`). |
| `/amule storage add NAME` | Mansion owners: who may use your Allegiance Mule (also `remove NAME`, `remove -all`, `allegiance on`/`off`, `list`). See [[Allegiance Mule]] |
| `/mule storage add NAME` | Let another account's character use your mule while it's summoned (`remove NAME`, `remove -all`, `list`). See [[Allegiance Mule]] |
| `/mule suit CODE` | Show only the items of a suit saved on the website's Suit Builder in your open mule; `/mule suit CODE take` moves them all into your pack. See [[Suit Builder]] |
| `/mule purge FILTER` | Delete many mule items at once, e.g. `/mule purge type:shield al<200`. Shows the matches first; `/mule purge confirm` removes them (held 7 days: `/mule purge undo`). See [[My Mule]] |
| `/arena` | Arena queues and stats. See [[Arena]] |
| `/town-owners` | Who owns each town. See [[Town Control]] |
| `/town-control-respite TOWN` | When your allegiance can attack a town again |
| `/buyrename NAME` | Rename your character. The first rename is free, the second costs 200 PK Trophies, and after that the price keeps rising, up to 20,000 |
| `/buytitle TITLE` | Give your character a custom title for 200 PK Trophies (32 characters max) |
| `/spendallxp` | Spend all your unspent XP on attributes, vitals and skills |
| `/flagtinker` | Make a level 1 character a Tinker. See [[Tinker characters]] |
| `/muleflag` | Make a character of level 5 or lower a mule: it gets an extra pack slot (after relogging) and never gains experience again. Permanent; it asks first |
| `/OfflineSwear NAME` | Swear allegiance to an offline character on your own account |
| `/ForceLogoffStuckCharacter NAME` | Log off a stuck character on your own account |
| `/fixinvisible` or `/fi` | Resend nearby monsters and NPCs if some are invisible |
| `/objsend` | Resend everything you can see, for rare invisible-object bugs |
| `/wiki CODE` | Link your account to the wiki (the code is shown on the wiki) |

**Stuck in peace mode?** If you can move but can't switch weapons, use a kit or go back into combat, wait: the server clears it on its own after 2 minutes. Logging out to character select also fixes it.
