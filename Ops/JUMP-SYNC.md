# Jump sync (staff notes)

Seven settings, all **off (or at the old value) by default**. With the defaults, movement is handled exactly as before.
They can be switched in game without a restart (`/modifybool NAME true|false`).

## Background

When a client jumps it sends a jump packet: jump power, velocity (relative to the way the character faces),
**the position and facing it left the ground from**, and 4 sequence numbers. ACE never read the position: it read the
sequence numbers from where the position starts and ignored the rest. So the server started every jump from its own
estimate of where the player was and which way they faced, and sent that direction to everyone nearby.
The server's estimate drifts from the client between position updates (about one a second), most of all during fast
turning and sliding.

Other clients only correct a player's spot from a position update that is flagged "on the ground". The server sets
that flag from its own simulation, not from the flag the client sends with every position.

## Settings

| Setting | What it does |
|---|---|
| `jump_use_client_start` | The jump starts from the spot and facing in the jump packet. The server faces the player that way at once (so the jump direction sent to other players is the real one) and applies the take-off spot on the next physics tick, like any other position from the client. |
| `position_use_client_contact` | Positions passed on to other players carry the moving player's own on-ground flag (from its position and movement packets) instead of the server simulation's. A landing is then never ignored by other clients, and a mid-air position is never treated as a landing. Experimental: watch two characters side by side before leaving it on. |
| `jump_sync_log` | Writes one `[JUMPSYNC]` line to the server log per jump, when the client reports its landing. For measuring; leave off normally. |

| `position_relay_seconds` | Default 1. A position that arrives with a key press or release is passed on to other players at most this often (the client's own once-a-second position report is always passed on). This was a fixed 1 second in ACE, whose own notes say to lower it if players glitch around during fast movement. Try 0.5, then 0.25. Lower means more corrections and more network traffic. |
| `position_relay_stop` | When a player stops within that limit of their last update, the spot where they stopped was never sent to other players. With this on it is sent once the limit is up (only for a player standing on the ground who is no longer moving). |

| `position_resync` | When a position from a player's client passes the normal checks (against the last position accepted) but the server's own copy of the player is more than a landblock away, the server's copy is moved to the client. Without it the position is refused, nothing re-syncs, and every later position is refused too (log: `failed transition for NAME`) until the player teleports, dies or relogs. Logs `[RESYNC]`. |
| `pk_silent_return_seconds` | PKs only, 0 = off, try 4. For a PK the server moves its own copy between the client's reports, from the keys it believes are held or a walk-to-target it started. If the client has sent no position for this many seconds and the copy has moved more than 3 m from the last reported position, the copy is put back there and stopped, and other players are told (no keys held, real position). Logs `[RESYNC]`. |

A position in the jump packet is only used if it is in the same or a neighbouring landblock, within the normal
position-update distance of where the server has the player, and passes the same movement check as any other position.

## Reading a [JUMPSYNC] line

`startDist` metres between the server's estimate and the client at take-off (-1 = the packet had no usable position).
`startAlong` the same, measured along the direction of travel: a small positive number is normal (the client is ahead of
the server by its ping); clearly negative would mean the packet's position is older than the server's.
`startDeg` degrees between the server's facing and the client's at take-off.
`air` seconds in the air. `landDist` metres between the server's simulation and the client's landing spot
(up to about 0.3 m of this is one physics tick of movement).
`serverLanded` 1 if the server's simulation had already landed when the client's landing arrived.
`passedOn` 1 if the landing was sent to other players, `passedOnGrounded` 1 if it was flagged on-ground (0 = other clients ignore it).
`clientStart` 1 if `jump_use_client_start` was on for that jump. `pk` 1 for a PK (full server simulation).

Summary of the last 24 hours (Linux):

```
docker logs --since 24h ace-server 2>&1 | grep -F "[JUMPSYNC]" | awk '{ n++; for (i = 1; i <= NF; i++) { p = index($i, "="); if (p > 0) v[substr($i, 1, p - 1)] = substr($i, p + 1) + 0 } if (v["pk"] == 1) pk++; if (v["clientStart"] == 1) cs++; if (v["startDist"] >= 0) { m++; sd += v["startDist"]; if (v["startDist"] > 1) s1++; if (v["startDist"] > 3) s3++; if (v["startDeg"] > 10) d10++; if (v["startDeg"] > 30) d30++; if (v["startAlong"] < -1) old++ } ld += v["landDist"]; if (v["landDist"] > 1) l1++; if (v["landDist"] > 3) l3++; if (v["passedOnGrounded"] == 0) ng++ } END { if (n == 0) { print "No [JUMPSYNC] lines found. Is jump_sync_log on?"; exit } mm = m; if (m == 0) m = 1; printf "Jumps logged: %d (PK: %d, with jump_use_client_start on: %d, packets with a position: %d)\n", n, pk, cs, mm; printf "TAKE-OFF  server estimate off by more than 1 m: %.0f%%   more than 3 m: %.0f%%   average: %.2f m\n", 100 * s1 / m, 100 * s3 / m, sd / m; printf "TAKE-OFF  server facing off by more than 10 degrees: %.0f%%   more than 30 degrees: %.0f%%\n", 100 * d10 / m, 100 * d30 / m; printf "TAKE-OFF  packet position older than the server estimate (should be near 0%%): %.0f%%\n", 100 * old / m; printf "LANDING   server estimate off by more than 1 m: %.0f%%   more than 3 m: %.0f%%   average: %.2f m\n", 100 * l1 / n, 100 * l3 / n, ld / n; printf "LANDING   not passed on to other players as on-ground: %.0f%%\n", 100 * ng / n }'
```

## Server copy away from the client (found 2026-12-01)

Live log, 24 hours: 1,609 `failed transition for` lines from two players. One was refused 1,464 times over 70 minutes, the
other 145 times in 61 seconds, with the server's copy 2 to 3 landblocks from the client. While that lasts other players get no
position updates for that player, and melee range and spell aim use the server's copy.

How the copy gets away: the client stops while the server keeps moving its copy. ACE's notes list client quirks where a key
release is never sent (see `ClearRawState`), and the PK walk-to-target (`CreateMoveToChain2`) has no time limit (the non-PK
one gives up after 15 seconds). `pk_silent_return_seconds` stops the copy getting away, `position_resync` recovers if it did.

Who is being refused right now (Linux): `docker logs --since 5m ace-server 2>&1 | grep -o "failed transition for .* from 0x" | sed "s/failed transition for //; s/ from 0x//" | sort | uniq -c`

Resyncs in the last 24 hours (Linux): `docker logs --since 24h ace-server 2>&1 | grep -F "[RESYNC]" | tail -40`
