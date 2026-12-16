#!/usr/bin/env bash
# JawnTide: the movement record (Logs/Movement_DATE.txt), summed up per character.
#
#   bash ~/JawnTide/Ops/tools/move-watch.sh               last 7 days, every character with lines
#   bash ~/JawnTide/Ops/tools/move-watch.sh 30            last 30 days
#   bash ~/JawnTide/Ops/tools/move-watch.sh 7 "Name"      that character only, with its last 15 jumps and 15 fastest stretches
#
# pace 1.00 = the fastest that character can run. See Ops/CHEAT-FLAGS.md.

days="${1:-7}"
who="${2:-}"
logs="${JAWNTIDE_LOGS:-$HOME/jawntide-server/Logs}"
since="$(date -d "$days days ago" +%F)"

files=$(ls "$logs"/Movement_*.txt 2>/dev/null | sort)

if [ -z "$files" ]; then
    echo "No movement record in $logs yet (Movement_DATE.txt)"
    exit 0
fi

lines=$(cat $files | awk -v since="$since" -v who="$who" '
    substr($0, 1, 10) < since { next }
    index($0, " MOVE name=\"") != 20 { next }
    who != "" && index($0, " MOVE name=\"" who "\" ") != 20 { next }
    { print }')

if [ -n "$lines" ]; then
echo "$lines" | awk '
function val(key) { if (match($0, " " key "=-?[0-9.]+")) return substr($0, RSTART + length(key) + 2, RLENGTH - length(key) - 2) + 0; return 0 }
{
    n = $0; sub(/^.* MOVE name="/, "", n); sub(/".*/, "", n);
    p = val("pace"); s = val("secs");
    w[n]++; sum[n] += p; secs[n] += s; metres[n] += val("metres"); if (p > max[n]) max[n] = p;
    if (val("peak") > peak[n]) peak[n] = val("peak");
    air[n] += val("air") * s; flagged[n] += val("flagged");
    b = (p < 0.90) ? 0 : (p < 1.00) ? 1 : (p < 1.05) ? 2 : (p < 1.10) ? 3 : (p < 1.20) ? 4 : (p < 1.30) ? 5 : 6;
    c[n, b]++;
    if (!(n in first)) first[n] = substr($0, 1, 16); last[n] = substr($0, 1, 16);
}
END {
    split("under 0.90,0.90 to 1.00,1.00 to 1.05,1.05 to 1.10,1.10 to 1.20,1.20 to 1.30,over 1.30", label, ",");
    for (n in w) {
        over = c[n, 2] + c[n, 3] + c[n, 4] + c[n, 5] + c[n, 6];
        printf "%s: %d stretches, %.1f minutes moving, %s to %s\n", n, w[n], secs[n] / 60, first[n], last[n];
        printf "  pace: average %.2f, highest %.2f, fastest single position %.2f | faster than its run in %d of %d (%d%%) | in the air %d%% of the time | hop guard objections %d\n", sum[n] / w[n], max[n], peak[n], over, w[n], 100 * over / w[n], 100 * air[n] / secs[n], flagged[n];
        for (b = 0; b < 7; b++) printf "    %-13s %5d  %3d%%\n", label[b + 1], c[n, b], 100 * c[n, b] / w[n];
    }
}'
fi

jumps=$(cat $files | awk -v since="$since" -v who="$who" '
    substr($0, 1, 10) < since { next }
    index($0, " JUMP name=\"") != 20 { next }
    who != "" && index($0, " JUMP name=\"" who "\" ") != 20 { next }
    { print }')

if [ -z "$lines" ] && [ -z "$jumps" ]; then
    echo "Nothing recorded in the last $days days${who:+ for $who}"
    exit 0
fi

if [ -n "$jumps" ]; then
    echo "$jumps" | awk '
function val(key) { if (match($0, " " key "=-?[0-9.]+")) return substr($0, RSTART + length(key) + 2, RLENGTH - length(key) - 2) + 0; return 0 }
{
    n = $0; sub(/^.* JUMP name="/, "", n); sub(/".*/, "", n);
    j[n]++; pw[n] += val("power"); cost[n] += val("cost");
    if (val("stronger") == 1) { st[n]++; r = val("upForPower") > 0 ? val("up") / val("upForPower") : 0; if (r > worst[n]) worst[n] = r }
    if (val("power") < 0.001 && val("up") > 1) np[n]++;
    if (val("stamina") < val("cost")) out[n]++;
    if (val("full") == 1) { f[n]++; g = val("ground"); if (g >= 0) fg[n, (g < 0.25) ? 0 : (g < 0.5) ? 1 : (g < 1) ? 2 : 3]++ }
}
END {
    for (n in j) {
        printf "%s: %d jumps, average power claimed %.2f, average stamina cost %d\n", n, j[n], pw[n] / j[n], cost[n] / j[n];
        printf "  faster off the ground than the power claimed gives: %d (%d%%), worst %.1f times | claimed no power: %d | with less stamina than the cost: %d\n", st[n], 100 * st[n] / j[n], worst[n], np[n], out[n];
        printf "  at full-power speed: %d (%d%%). On the ground before those (estimate): under 0.25s %d, to 0.5s %d, to 1s %d, longer %d\n", f[n], 100 * f[n] / j[n], fg[n, 0], fg[n, 1], fg[n, 2], fg[n, 3];
    }
}'
fi

if [ -n "$who" ] && [ -n "$jumps" ]; then
    echo "Last 15 jumps:"
    echo "$jumps" | tail -n 15 | sed -E 's/^([0-9-]+ [0-9:]+) JUMP name="[^"]*" acct="[^"]*" /\1 /; s/ jumpSkill=.*$//'
fi

if [ -n "$who" ] && [ -n "$lines" ]; then
    echo "Fastest 15 stretches:"
    echo "$lines" | sed -E 's/^([0-9-]+ [0-9:]+) MOVE name="[^"]*" acct="[^"]*" /\1 /' | awk '{ p = $0; sub(/^.* pace=/, "", p); sub(/ .*/, "", p); print p "\t" $0 }' | sort -rn | head -15 | cut -f2-
fi
