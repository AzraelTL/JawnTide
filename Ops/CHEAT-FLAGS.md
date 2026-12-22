# Cheat flags (staff notes)

The server writes a `[FLAG]` line to its log when a client reports more than its character can do.
**Log only**: nothing is refused, changed, or shown to any player. Staff characters (plussed) are left out.

On by default. `/modifybool cheat_flag_log false` turns it off, no restart needed.

## Who is flagged

Linux (live):

    bash ~/JawnTide/Ops/tools/cheat-flags.sh              # last 7 days, one line per player, most flagged first
    bash ~/JawnTide/Ops/tools/cheat-flags.sh 30           # last 30 days
    bash ~/JawnTide/Ops/tools/cheat-flags.sh 7 "Name"     # that player's own lines

It reads the log files in `~/jawntide-server/Logs`, which survive deploys (about 200 MB of history).

## The three kinds

Every limit is the most the character could do **carrying nothing**, with the **highest Run / Jump skill the server
has had for it in the last 10 to 20 seconds** (so a buff running out or a debuff landing never causes a line).

| Line | Means | Read it as |
|---|---|---|
| `CLOCK gained=1.9s in=15s` | The client's clock ran ahead of real time by that much. Lag cannot cause this: lag only makes a client look *behind*. | Any line is worth a look. The summary adds up the seconds gained. |
| `JUMP up=14.2 maxUp=10.2 jumpSkill=400 needsJump=1123` | The jump left the ground faster upward than a full-power jump at the server's Jump skill. `needsJump` = the skill that jump takes. | The client's Jump skill (or Strength / Coordination) is not what the server has. |
| `JUMP along=16.0 maxAlong=11.3 runSkill=400 needsRun=800` | The jump carried more ground speed than the server's Run skill gives. A running jump carries exactly the client's own run speed. | The client's Run skill (or Quickness) is not what the server has. |
| `SPEED avg=17.0 maxSpeed=11.3 times=1.50 over=16s farthest=17m/0.84s` | Over 15 seconds or more the character covered more ground than its fastest run. `farthest` = the longest single move in that time and how long after the move before it. | Steady `times=1.5`: running too fast (clock or Run skill). One huge `farthest` with a short time: a jump in position. |

`needsRun=none` / `needsJump=none` = more than any skill gives. `more=N` = N further findings of that kind in the
10 seconds before the line (a line is written at most every 10 seconds per player and kind).

What does **not** cause a line: lag and connection stalls of any length (time is measured as the server received the
positions, and a silence always falls in the same measurement as the distance reported after it), server hitches,
teleports and portals, falling, sliding down slopes.

What is **not** seen: a jump in position of less than roughly 50 m (cannot be told from lag), a character that
moves after standing still, and anything that does not show in movement.

One line for a player in a week is nothing. The same player on several lines, or a large number on one line, is a pattern.

## HOP: a position the character could not have reached (hop_guard)

`HOP kind=standing moved=20.0m in=0.31s allowed=4.0m rise=0.0m maxSpeed=11.3 runSkill=400 in10s=3 refused=1 from=... to=...`

Written when a client reports a position it could not have moved to. Unlike the lines above, this one can also
**refuse** the position: the server keeps the character where it was and sends the client back.

| `kind` | Means |
|---|---|
| `standing` | The client had no forward, backward or sidestep key down, was on the ground, and nothing was playing out for it on the server (no swing, emote, turn, jump or walk-up to a target). Not counted: a move at up to one and a half times its run for the time it took, which is the charge the game itself uses to walk a character up to something it uses or attacks. Its next position was more than `hop_guard_standing_distance` away. A client that starts moving always sends the key press first, from where it stands, so lag does not cause this. |
| `wall` | A move faster than the character runs, and the server's own trace of the straight line to the reported spot is stopped by something solid (`allowed` = how far the trace got). Set by `hop_guard_walls`, separately from the other two. Can also happen to an honest player who runs round a corner during a lag stall. |
| `inside` | Indoors, a move of any length that ends at a spot inside none of the rooms (in a wall, or behind one), and the server's own trace to it is stopped on the way (`allowed` = how far the trace got). Also set by `hop_guard_walls`. |
| `speed` | One position covers more ground than the time since the last one allows, or further than its fastest run allows, after allowing for time with nothing arriving (lag) up to `hop_guard_seconds`. |

`cmd=1` = a movement command arrived since the last position (so not a standstill). `key=1` = a movement key is down.
`air=1` = it jumped or dropped more than 3 m, so the whole gap counts as travel time.

`in10s` = how many in the last 10 seconds: several a fraction of a second apart is a tool retrying after being sent back.
`refused=1` = the position was refused. `rise` = change in height.

| `hop_guard` | |
|---|---|
| 0 | Off |
| 1 | Log only (default) |
| 2 | Refuse `standing` hops, log `speed` |
| 3 | Refuse both |

Not counted as a hop: teleports, portals, recalls, death, logging in, sliding down a slope, a melee attacker carried
along by its target, and staff characters.

| `hop_guard_walls` | |
|---|---|
| 0 | Off |
| 1 | Log `wall` only (default) |
| 2 | Refuse `wall` moves |

Not stopped: a hop made while a movement key is held, up to about `hop_guard_seconds` of running distance, over open
ground or made during a jump. Those show as `speed` lines once they add up to more than the character can run.

| Setting | Default | |
|---|---|---|
| `hop_guard` | 1 | See above (`/modifylong hop_guard N`) |
| `hop_guard_walls` | 1 | See above (`/modifylong hop_guard_walls N`) |
| `hop_guard_standing_distance` | 4 | Metres: a move from a standstill further than this is a hop |
| `hop_guard_ratio` | 1.3 | Times the fastest run a character may travel |
| `hop_guard_seconds` | 1.5 | Seconds of travel banked while nothing arrives. Higher = more lag tolerance, larger hop gets through while running |
| `hop_guard_resync` | true | After a refusal, drop what the client sent before the send-back reached it (at most 2 s) instead of judging and logging it again |

## Settings

| Setting | Default | |
|---|---|---|
| `cheat_flag_log` | true | The switch for all of it |
| `cheat_flag_speed_ratio` | 1.3 | SPEED: times the fastest run. Running forward while strafing is about 1.07 |
| `cheat_flag_jump_ratio` | 1.1 | JUMP: times the most the skill allows |
| `cheat_flag_clock_seconds` | 0.75 | CLOCK: seconds gained within about a minute. 0 = no clock lines |

Lower = stricter. They can be changed in game at any time (`/modifydouble NAME VALUE`).

## The older checks (stock ACE), shown in the same summary

| Column | Log line | |
|---|---|---|
| timesync | `NAME - TimeSync error` | Client clock more than 2 s off and still drifting, 5 echoes in a row |
| kicked | `NAME - disconnected for speedhacking` | The same, 10 in a row: the server logged them off |
| 50m+ | `MOVEMENT SPEED: NAME trying to move` | A move of over 50 m and more than a landblock, refused |
| z-pos | `z-pos hacking detected for NAME` | Over 10 m above the last ground position, more than a second after the last jump and still in the air: pulled back. Also happens to honest players on steep ground |

## The movement record (Logs/Movement_DATE.txt)

A text file a day in the server's Logs folder, apart from the server log, for looking things up later. One line per
jump (`JUMP`) and, when asked for, per 5 seconds of movement (`MOVE`). Every line starts with the time (UTC) and the
kind, then `name="..." acct="..."` and the details as `key=value`.

| Setting | Default | |
|---|---|---|
| `move_log` | 1 | 0 = only characters being watched with `/watchmove`. 1 = every jump of every player. 2 = also every player's 5-second stretches (large) |
| `move_log_days` | 14 | Files older than this are removed. 0 = keep all |

    bash ~/JawnTide/Ops/tools/move-watch.sh 7 "Name"                              # summed up
    grep -h ' JUMP name="Name" ' ~/jawntide-server/Logs/Movement_*.txt | tail     # the lines themselves

Staff characters with a + are left out unless they are being watched. `watched=1` = written because of `/watchmove`.

## Watching one character's pace (/watchmove)

The checks above only write a line when a limit is passed. `/watchmove` records everything one named character does,
so a pace held just under the limits shows up, and so does every jump.

    /watchmove Name            start, 120 minutes (the character can be offline; it is told nothing)
    /watchmove Name 600        start, 600 minutes (at most 1440)
    /watchmove report Name     what has been collected
    /watchmove off Name        the report, then stop and forget
    /watchmove list

    bash ~/JawnTide/Ops/tools/move-watch.sh              # the same from the server log, every watched character
    bash ~/JawnTide/Ops/tools/move-watch.sh 7 "Name"     # one character, with its 15 fastest stretches

It adds up the ground covered in the positions the client reports and writes one `MOVE` line to the movement record for every
5 seconds the character spends moving. `pace` = that stretch's speed against the fastest the character can run
(1.00), with the highest Run skill it had in the last 20 seconds. Standing still, stalls over 3 seconds and refused
positions are left out, so a stretch is 5 seconds of movement however long it took.

Reading it:

- An honest character sits at or under 1.00. Stop-and-go, turning and walking pull the pace down, never up.
- A stretch a little over 1.00 now and then is timing (positions held up and arriving late) or a slope (`rise`
  well below 0: sliding downhill is faster than running).
- Many stretches in one narrow band over 1.00 (most of them 1.10 to 1.20, say) is a speed tool set under the limit.
- `peak` = the fastest single position in the stretch. It is noisy; the pace of the whole stretch is the number to use.

**Jumps.** Every jump writes a `JUMP` line to the movement record (every player's with `move_log` at 1, otherwise watched characters only), and the `/watchmove` report has a jumps section.
The server takes a jump's speed from the client, takes stamina for the power the client claims, and does not time
the charge-up. So a changed client can send a full-speed jump at once, claim little power for it and pay little
stamina, and none of the checks above object because the jump is no more than a full-power one.

- `power` = what the client claimed (0 to 1). `up` = the upward speed it sent. `upForPower` = what that power gives at
  its Jump skill and load. `upFull` = a full-power jump. `stronger=1` = `up` is well above `upForPower`.
- `since` = seconds since its jump before. `ground` = how much of that was on the ground, estimated from the time
  the jump before spent in the air on level ground (jumping down a slope makes it look shorter).
- `stamina` and `cost` = what it had and what the server took. `pk=1` = the PK cost (100 to 200) applied.

An honest client: `up` follows `upForPower`. A changed one: full speed on little claimed power (`stronger=1`).
Time on the ground says nothing either way: a jump can be charged while still in the air and let go on landing,
so full-power jumps one after another with no pause are ordinary play. The report no longer counts it.

Always watch a character you trust in the same place for comparison before deciding. Needs `hop_guard` at 1 or
higher. Kept in memory: a restart ends every watch, the lines in the movement record stay. Nothing is posted to any channel.

## What the hop guard lets through on purpose (lag)

Found from the first days of running it at 3. None of these were hops:

- **Positions arriving in a bunch.** A stall holds several positions up and they arrive a tenth of a second apart. Each
  one is now also judged together with the 4 seconds before it: if that stretch as a whole fits the fastest run, the
  position is taken. The wall check is likewise skipped when that stretch is no more than a plain run.
- **A long gap while running.** A character with a movement key down that is silent for 2 to 6 seconds has been running
  the whole time. The gap counts in full; `hop_guard_seconds` only caps time banked while standing.
- **A client the server has as standing that is plainly moving.** Positions about a second apart, each within a run of
  the last, are a moving client whatever the server has for its keys. `standing` is kept for the real case: nothing
  for a while, then a position somewhere else with no movement command.
- **The same refusal over and over.** After a send-back the client's earlier positions are still on their way. They
  are dropped until the client shows it has taken the send-back (the number it puts on every position), for at most
  2 seconds. The next `[FLAG] HOP` line for that character ends in `sync=ok:N` (N dropped, client took it) or
  `sync=timeout:N` (it never did within 2 seconds). Many `timeout` lines for honest players = turn `hop_guard_resync` off.
- **A destination with cell 0** is not a place and is not measured.

The SPEED check now measures from the position the client reported before, not from the server's copy, and starts
over whenever the hop guard does.
