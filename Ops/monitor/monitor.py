"""
JawnTide resource monitor (read-only).

Every INTERVAL_SECONDS it reads the game databases with a SELECT-only user and keeps a snapshot of:
  - every account: last login, last IP, every IP it logged in from (from ace_log.character_login_log)
  - every character: level, total XP, played time (Age), where it was last saved, and how much of each
    tracked currency it holds
    (main pack and side packs), plus each account's My Mule storage, house storage (chests in a house one of its
    characters owns) and bank (account_bank); anything else (ground, vendors, unowned houses) counts as "elsewhere"
It stores per-account currency totals and per-character XP/played-time/location changes in a small SQLite file
for history (XP gain rates and leveling spots come from that), and serves web pages on PORT.
It never writes to the game databases. Its one write is the wiki contributor list (ace_wiki.contributor), set with
the Wiki checkboxes on the Levels page.
"""
import base64
import hashlib
import hmac
import html
import json
import re
import os
import sqlite3
import threading
import time
import traceback
from datetime import datetime, timedelta
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import parse_qs, quote, urlparse

import pymysql

DB = dict(host=os.environ.get("DB_HOST", "ace-db"), port=int(os.environ.get("DB_PORT", "3306")),
          user=os.environ.get("DB_USER", "monitor"), password=os.environ.get("DB_PASSWORD", ""),
          charset="utf8mb4", connect_timeout=10, read_timeout=60)
INTERVAL = max(60, int(os.environ.get("INTERVAL_SECONDS", "600")))
PORT = int(os.environ.get("PORT", "8080"))
DATA = os.environ.get("DATA_FILE", "/data/monitor.sqlite")
HISTORY_DAYS = int(os.environ.get("HISTORY_DAYS", "30"))

# Tracked items: these first (WCID:label), then every alternate currency any vendor uses (read from ace_world on
# each snapshot, so a vendor given a new currency is picked up automatically). Columns nobody holds are hidden.
EXTRA_ITEMS = ("273:Pyreals,20630:MMD (Trade Note 250k),1000002:PK Trophy,1000003:Phial of Bloody Tears,"
               "480608:Darkbeat Key,490364:Hera Key,52968:Infused Amber Shard,52969:Corrupted Amber Shard,"
               "490321:Lum Exchange Token,510000:A Box,30258:Shimmering Skeleton Key,34276:Empyrean Trinket,"
               "34277:Falatacot Trinket")
EXTRA = []
for part in os.environ.get("EXTRA_ITEMS", EXTRA_ITEMS).split(","):
    if ":" in part:
        w, label = part.split(":", 1)
        EXTRA.append((int(w.strip()), label.strip()))

PROP_INT_STACKSIZE = 12
PROP_INT_AGE = 125
PROP_INT_LEVEL = 25
PROP_INT64_TOTAL_XP = 1
POSITION_LOCATION = 1
PROP_IID_CONTAINER = 2
PROP_IID_PATRON = 25
PROP_IID_HOUSE_OWNER = 32
WEENIE_TYPE_HOUSE = 53
WEENIE_TYPE_STORAGE = 57
PROP_IID_MULE_NEXT = 20003  # JawnTide My Mule: next container in an account's storage chain

# JawnTide Bank: account_bank currency codes -> the tracked WCID they count toward (pyreals are a pyreal value).
# Luminance isn't an item, so it gets its own pseudo column.
LUMINANCE = -1
BANK_CODES = {"pyreals": 273, "pk_trophies": 1000002, "key_darkbeat": 480608, "key_hera": 490364,
              "key_skeleton": 30258, "luminance": LUMINANCE}
PROP_IID_MONARCH = 26
# Staff accounts (accessLevel > 0, plus any names in SKIP_ACCOUNTS) are left out of the report pages: Accounts, Top
# holders, Bank, Levels and Allegiances. Their own account pages still work.
SKIP_ACCOUNTS = {n.strip().lower() for n in os.environ.get("SKIP_ACCOUNTS", "").split(",") if n.strip()}
WINDOWS = (1, 6, 24, 72, 168)  # hours offered on the Levels page

state = {"snapshot": None, "error": None, "taken": None, "duration": None}
lock = threading.Lock()


# ---------------------------------------------------------------- collecting

def query(cur, sql, args=None):
    cur.execute(sql, args)
    return cur.fetchall()


def take_snapshot():
    started = time.time()
    conn = pymysql.connect(**DB)
    try:
        cur = conn.cursor()
        cur.execute("SET SESSION TRANSACTION READ ONLY")
        currencies = list(EXTRA)
        known = {w for w, _ in currencies}
        for (wcid, name) in query(cur, """
                SELECT d.value, MAX(s.value)
                FROM ace_world.weenie_properties_d_i_d d
                LEFT JOIN ace_world.weenie_properties_string s ON s.object_Id = d.value AND s.type = 1
                WHERE d.type = 57 AND d.value <> 0
                GROUP BY d.value"""):
            if wcid not in known:
                currencies.append((int(wcid), name or f"WCID {wcid}"))
                known.add(wcid)
        currencies = currencies[:len(EXTRA)] + [(LUMINANCE, "Banked luminance")] + sorted(currencies[len(EXTRA):], key=lambda c: c[1].lower())
        WCIDS = [w for w, _ in currencies]

        accounts = {}
        for (aid, name, level, last_time, last_ip, created, created_ip, logins, banned) in query(cur, """
                SELECT accountId, accountName, accessLevel, last_Login_Time, inet6_ntoa(last_Login_I_P),
                       create_Time, inet6_ntoa(create_I_P), total_Times_Logged_In, banned_Time
                FROM ace_auth.account"""):
            accounts[aid] = dict(id=aid, name=name, level=level, last_login=last_time, last_ip=last_ip or "",
                                 created=created, created_ip=created_ip or "", logins=logins, banned=banned,
                                 characters=[], ips={}, totals={w: 0 for w in WCIDS},
                                 carried={w: 0 for w in WCIDS}, mule={w: 0 for w in WCIDS}, house={w: 0 for w in WCIDS},
                                 bank={w: 0 for w in WCIDS})

        chars = {}
        # deleted = marked deleted, or deleted in game with the restore window over (the mark is only set the next time
        # the account opens its character list)
        for (cid, aid, name, deleted, age, level, xp, cell) in query(cur, """
                SELECT c.id, c.account_Id, c.name, (c.is_Deleted = 1 OR (c.delete_Time > 0 AND c.delete_Time < UNIX_TIMESTAMP())),
                       COALESCE(a.value, 0), COALESCE(l.value, 1),
                       COALESCE(x.value, 0), p.obj_Cell_Id
                FROM ace_shard.`character` c
                LEFT JOIN ace_shard.biota_properties_int a ON a.object_Id = c.id AND a.type = %s
                LEFT JOIN ace_shard.biota_properties_int l ON l.object_Id = c.id AND l.type = %s
                LEFT JOIN ace_shard.biota_properties_int64 x ON x.object_Id = c.id AND x.type = %s
                LEFT JOIN ace_shard.biota_properties_position p ON p.object_Id = c.id AND p.position_Type = %s""",
                (PROP_INT_AGE, PROP_INT_LEVEL, PROP_INT64_TOTAL_XP, POSITION_LOCATION)):
            ch = dict(id=cid, account=aid, name=name, deleted=bool(deleted and deleted != b"\x00"), age=int(age or 0),
                      level=int(level or 1), xp=int(xp or 0), landblock=(int(cell) >> 16) if cell else None,
                      holdings={w: 0 for w in WCIDS})
            chars[cid] = ch
            if aid in accounts:
                accounts[aid]["characters"].append(ch)

        for (cid, ptype, value) in query(cur, """
                SELECT p.object_Id, p.type, p.value
                FROM ace_shard.biota_properties_i_i_d p
                JOIN ace_shard.`character` c ON c.id = p.object_Id
                WHERE p.type IN (%s, %s)""", (PROP_IID_PATRON, PROP_IID_MONARCH)):
            ch = chars.get(cid)
            if ch is not None:
                ch["patron" if ptype == PROP_IID_PATRON else "monarch"] = int(value)

        whitelist = set()
        for (value,) in query(cur, "SELECT value FROM ace_shard.config_properties_string WHERE `key` = 'town_control_alleglist'"):
            whitelist |= {int(x) for x in (value or "").split(",") if x.strip().isdigit()}

        # JawnTide My Mule: every container in each account's storage chain belongs to that account
        mule_of = {}
        bank_log = []
        try:
            heads = {int(c): int(a) for a, c in query(cur, "SELECT account_Id, container_Id FROM ace_shard.account_mule WHERE container_Id <> 0")}
            nxt = {int(o): int(v) for o, v in query(cur, "SELECT object_Id, value FROM ace_shard.biota_properties_i_i_d WHERE type = %s", (PROP_IID_MULE_NEXT,))}
            for head, aid in heads.items():
                c, seen = head, set()
                while c and c not in seen:
                    seen.add(c)
                    mule_of[c] = aid
                    c = nxt.get(c)
        except pymysql.err.ProgrammingError:
            pass  # no account_mule table yet

        # House storage: every storage chest is linked to its house in the world data; the house's owner is a character
        house_of_chest = {}
        try:
            house_of_chest = {int(c): int(p) for p, c in query(cur, """
                    SELECT l.parent_GUID, l.child_GUID
                    FROM ace_world.landblock_instance_link l
                    JOIN ace_world.landblock_instance hp ON hp.guid = l.parent_GUID
                    JOIN ace_world.weenie hw ON hw.class_Id = hp.weenie_Class_Id AND hw.type = %s
                    JOIN ace_world.landblock_instance sc ON sc.guid = l.child_GUID
                    JOIN ace_world.weenie sw ON sw.class_Id = sc.weenie_Class_Id AND sw.type = %s""", (WEENIE_TYPE_HOUSE, WEENIE_TYPE_STORAGE))}
        except pymysql.err.MySQLError:
            pass  # the monitor user can't read the house links yet (see README: SELECT on ace_world.weenie, landblock_instance, landblock_instance_link)
        house_owner = {int(o): int(v) for o, v in query(cur, "SELECT object_Id, value FROM ace_shard.biota_properties_i_i_d WHERE type = %s", (PROP_IID_HOUSE_OWNER,))}

        def house_account(container):
            owner = chars.get(house_owner.get(house_of_chest.get(container)))
            return owner["account"] if owner else None

        # JawnTide Bank
        try:
            for aid, code, amount in query(cur, "SELECT account_Id, currency, amount FROM ace_shard.account_bank WHERE amount <> 0"):
                w = BANK_CODES.get(code)
                if w is not None and aid in accounts and w in accounts[aid]["bank"]:
                    accounts[aid]["bank"][w] += int(amount)
            bank_log = query(cur, """SELECT logged_At, account_Id, character_Name, action, currency, amount, balance_After,
                                         other_Account_Id, other_Character_Name, details
                                  FROM ace_shard.account_bank_log ORDER BY id DESC LIMIT 300""")
        except pymysql.err.ProgrammingError:
            pass  # no bank tables yet

        elsewhere = {w: 0 for w in WCIDS}
        if WCIDS:
            marks = ",".join(["%s"] * len(WCIDS))
            for (wcid, stack, c1, c2) in query(cur, f"""
                    SELECT b.weenie_Class_Id, COALESCE(s.value, 1), c1.value, c2.value
                    FROM ace_shard.biota b
                    LEFT JOIN ace_shard.biota_properties_int s ON s.object_Id = b.id AND s.type = %s
                    LEFT JOIN ace_shard.biota_properties_i_i_d c1 ON c1.object_Id = b.id AND c1.type = %s
                    LEFT JOIN ace_shard.biota_properties_i_i_d c2 ON c2.object_Id = c1.value AND c2.type = %s
                    WHERE b.weenie_Class_Id IN ({marks})""", (PROP_INT_STACKSIZE, PROP_IID_CONTAINER, PROP_IID_CONTAINER, *WCIDS)):
                owner = chars.get(c1) or chars.get(c2)
                amount = int(stack or 1)
                mule_account = mule_of.get(c1) or mule_of.get(c2)
                house_acct = house_account(c1) or house_account(c2)
                if owner:
                    owner["holdings"][wcid] += amount
                elif mule_account in accounts:
                    accounts[mule_account]["mule"][wcid] += amount
                elif house_acct in accounts:
                    accounts[house_acct]["house"][wcid] += amount
                else:
                    elsewhere[wcid] += amount

        by_name = {a["name"]: a for a in accounts.values()}
        for (account_name, ip, first, last, n) in query(cur, """
                SELECT accountName, sessionIP, MIN(loginDateTime), MAX(loginDateTime), COUNT(*)
                FROM ace_log.character_login_log
                GROUP BY accountName, sessionIP"""):
            a = by_name.get(account_name)
            if a is not None:
                a["ips"][ip or ""] = dict(first=first, last=last, logins=n)
        conn.commit()
    finally:
        conn.close()

    ip_accounts = {}
    for a in accounts.values():
        for ip in set(list(a["ips"].keys()) + ([a["last_ip"]] if a["last_ip"] else [])):
            if ip:
                ip_accounts.setdefault(ip, set()).add(a["name"])
        for ch in a["characters"]:
            for w in WCIDS:
                a["carried"][w] += ch["holdings"][w]
        for w in WCIDS:
            a["totals"][w] = a["carried"][w] + a["mule"][w] + a["house"][w] + a["bank"][w]
        live = [c for c in a["characters"] if not c["deleted"]] or a["characters"]
        a["top_character"] = max(live, key=lambda c: c["age"], default=None)
        a["holders"] = {}
        for w in WCIDS:
            best = max(a["characters"], key=lambda c: c["holdings"][w], default=None)
            a["holders"][w] = best if best and best["holdings"][w] > 0 else None

    held = {w for w in WCIDS if elsewhere[w] or any(a["totals"][w] for a in accounts.values())}
    staff = {aid for aid, a in accounts.items() if (a["level"] or 0) > 0 or a["name"].lower() in SKIP_ACCOUNTS}
    snap = dict(taken=datetime.now(), accounts=accounts, characters=chars, elsewhere=elsewhere, staff=staff,
                ip_accounts={k: sorted(v) for k, v in ip_accounts.items()},
                currencies=currencies, held=held, wcids=WCIDS, whitelist=whitelist, bank_log=bank_log)
    save_history(snap)
    return snap, time.time() - started


def history_db():
    os.makedirs(os.path.dirname(DATA) or ".", exist_ok=True)
    db = sqlite3.connect(DATA)
    db.execute("CREATE TABLE IF NOT EXISTS history (ts TEXT, account TEXT, wcid INTEGER, amount INTEGER)")
    db.execute("CREATE INDEX IF NOT EXISTS history_account ON history (account, ts)")
    # One row per character per snapshot in which its XP, played time or location changed (offline characters add nothing).
    db.execute("CREATE TABLE IF NOT EXISTS char_history (ts TEXT, cid INTEGER, xp INTEGER, age INTEGER, level INTEGER, landblock INTEGER)")
    db.execute("CREATE INDEX IF NOT EXISTS char_history_cid ON char_history (cid, ts)")
    db.execute("CREATE INDEX IF NOT EXISTS char_history_ts ON char_history (ts)")
    return db


last_char_row = None  # cid -> (xp, age, landblock) as last written to char_history


def save_history(snap):
    db = history_db()
    try:
        ts = snap["taken"].strftime("%Y-%m-%d %H:%M")
        rows = [(ts, a["name"], w, a["totals"][w]) for a in snap["accounts"].values() for w in snap["wcids"] if a["totals"][w]]
        db.executemany("INSERT INTO history VALUES (?, ?, ?, ?)", rows)
        global last_char_row
        if last_char_row is None:
            last_char_row = {cid: (xp, age, lb) for cid, xp, age, lb in db.execute("""
                SELECT h.cid, h.xp, h.age, h.landblock FROM char_history h
                JOIN (SELECT cid, MAX(ts) AS mts FROM char_history GROUP BY cid) m ON h.cid = m.cid AND h.ts = m.mts""")}
        crow = []
        for c in snap["characters"].values():
            if c["deleted"]:
                continue
            cur = (c["xp"], c["age"], c["landblock"])
            if last_char_row.get(c["id"]) != cur:
                crow.append((ts, c["id"], c["xp"], c["age"], c["level"], c["landblock"]))
                last_char_row[c["id"]] = cur
        db.executemany("INSERT INTO char_history VALUES (?, ?, ?, ?, ?, ?)", crow)
        cutoff = (datetime.now() - timedelta(days=HISTORY_DAYS)).strftime("%Y-%m-%d %H:%M")
        db.execute("DELETE FROM history WHERE ts < ?", (cutoff,))
        db.execute("DELETE FROM char_history WHERE ts < ?", (cutoff,))
        db.commit()
    finally:
        db.close()


def collector():
    while True:
        try:
            snap, took = take_snapshot()
            with lock:
                state.update(snapshot=snap, error=None, taken=snap["taken"], duration=took)
            print(f"{datetime.now():%Y-%m-%d %H:%M:%S} snapshot: {len(snap['accounts'])} accounts, "
                  f"{len(snap['characters'])} characters, {len(snap['currencies'])} currencies tracked "
                  f"({len(snap['held'])} held by someone), {took:.2f}s", flush=True)
        except Exception as ex:
            with lock:
                state["error"] = f"{datetime.now():%Y-%m-%d %H:%M:%S}: {ex}"
            traceback.print_exc()
        time.sleep(INTERVAL)


# ---------------------------------------------------------------- pages

e = lambda v: html.escape("" if v is None else str(v))


def fmt_age(seconds):
    seconds = int(seconds or 0)
    d, rem = divmod(seconds, 86400)
    h, rem = divmod(rem, 3600)
    return f"{d}d {h}h" if d else f"{h}h {rem // 60}m"


def fmt_n(n):
    return f"{n:,}" if n else ""


def fmt_t(t):
    return t.strftime("%Y-%m-%d %H:%M") if hasattr(t, "strftime") else ("" if t is None else str(t))


def fmt_lb(lb):
    return f"0x{lb:04X}" if lb is not None else ""


def account_link(name):
    return f'<a href="/account?name={quote(name)}">{e(name)}</a>'


def ip_link(ip):
    return f'<a href="/ip?addr={quote(ip)}">{e(ip)}</a>' if ip else ""


STYLE = """
:root { color-scheme: light dark; --bg:#f6f7f9; --fg:#1d2330; --muted:#667085; --line:#d7dbe2; --card:#fff; --hl:#fff4cc; --acc:#2563eb; }
@media (prefers-color-scheme: dark) { :root { --bg:#14171c; --fg:#e6e8eb; --muted:#9aa3b2; --line:#2c323c; --card:#1b1f26; --hl:#3a3218; --acc:#7aa2ff; } }
body { font: 14px/1.4 system-ui, sans-serif; margin: 0; background: var(--bg); color: var(--fg); }
header { padding: 12px 20px; border-bottom: 1px solid var(--line); background: var(--card); display:flex; gap:20px; align-items:baseline; flex-wrap:wrap; }
header b { font-size: 17px; } header a { margin-right: 12px; }
main { padding: 16px 20px; } a { color: var(--acc); text-decoration: none; } a:hover { text-decoration: underline; }
.wrap { overflow-x: auto; background: var(--card); border: 1px solid var(--line); border-radius: 6px; margin-bottom: 18px; }
table { border-collapse: collapse; width: 100%; } th, td { padding: 5px 9px; border-bottom: 1px solid var(--line); text-align: left; white-space: nowrap; }
th { position: sticky; top: 0; background: var(--card); font-weight: 600; } td.n, th.n { text-align: right; font-variant-numeric: tabular-nums; }
tr.shared td { background: var(--hl); } ul.tree { margin: 4px 0 4px 18px; padding: 0; } ul.tree li { margin: 2px 0; }
details { background: var(--card); border: 1px solid var(--line); border-radius: 6px; margin-bottom: 8px; padding: 6px 10px; } summary { cursor: pointer; }
code { font: 12.5px ui-monospace, Menlo, monospace; } td.wrapd { white-space: normal; min-width: 260px; max-width: 520px; } tr.changed td { background: var(--hl); }
.filters { display:flex; gap:10px; flex-wrap:wrap; align-items:center; margin: 0 0 12px; } .filters input[type=search] { flex: 1 1 280px; min-width:0; padding:6px 9px; font:inherit; border:1px solid var(--line); border-radius:6px; background:var(--card); color:var(--fg); } .filters select { font:inherit; padding:5px 8px; border:1px solid var(--line); border-radius:6px; background:var(--card); color:var(--fg); }
.yes { color: #1e8e3e; font-weight: 600; } .no { color: #c0392b; font-weight: 600; } .muted { color: var(--muted); } .err { color: #c0392b; } form.inline { display: inline; } h2 { font-size: 16px; margin: 18px 0 8px; }
"""


def page(title, body, refresh=True):
    with lock:
        taken, err, took = state["taken"], state["error"], state["duration"]
    status = f"Snapshot {fmt_t(taken)} ({took:.1f}s), every {INTERVAL // 60} min" if taken else "No snapshot yet"
    if err:
        status += f' <span class="err">Last error: {e(err)}</span>'
    return f"""<!doctype html><html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
{'<meta http-equiv="refresh" content="300">' if refresh else ""}<title>{e(title)} - JawnTide monitor</title><style>{STYLE}</style></head><body>
<header><b>JawnTide monitor</b><nav><a href="/">Accounts</a><a href="/find">Find</a><a href="/levels">Levels</a><a href="/allegiances">Allegiances</a><a href="/top">Top holders</a><a href="/bank">Bank</a><a href="/ips">Shared IPs</a><a href="/settings">Settings</a><a href="/casting">Casting</a><a href="/pvp">PvP damage</a><a href="/dummy">Target Drudge</a><a href="/weapons">Weapon tests</a></nav>
<span class="muted">{status}</span></header><main>{body}</main></body></html>"""


def snapshot_or_wait():
    with lock:
        return state["snapshot"]


def shown(snap):
    """Currencies at least one character (or 'elsewhere') holds, in tracking order."""
    return [(w, label) for w, label in snap["currencies"] if w in snap["held"]]


def split_title(a, w):
    """Hover text showing where an account's total is: carried / mule / house / bank (only when not all carried)."""
    if a["mule"][w] or a["house"][w] or a["bank"][w]:
        return f' title="carried {a["carried"][w]:,}, mule {a["mule"][w]:,}, house {a["house"][w]:,}, bank {a["bank"][w]:,}"'
    return ""


def overview(sort):
    snap = snapshot_or_wait()
    if not snap:
        return page("Accounts", "<p>Waiting for the first snapshot.</p>")
    CURRENCIES = shown(snap)
    WCIDS = [w for w, _ in CURRENCIES]
    staff = snap.get("staff", set())
    accounts = [a for a in snap["accounts"].values() if a["id"] not in staff]
    key = int(sort) if sort and sort.isdigit() and int(sort) in WCIDS else (20630 if 20630 in WCIDS else (WCIDS[0] if WCIDS else None))
    accounts.sort(key=lambda a: (-(a["totals"].get(key, 0) if key else 0), a["name"].lower()))
    shared = {ip for ip, names in snap["ip_accounts"].items() if len(names) > 1}
    head = "".join(f'<th class="n"><a href="/?sort={w}">{e(label)}</a></th>' for w, label in CURRENCIES)
    rows = []
    for a in accounts:
        top = a["top_character"]
        ips = set(a["ips"].keys()) | ({a["last_ip"]} if a["last_ip"] else set())
        is_shared = bool(ips & shared)
        cells = "".join(f'<td class="n"{split_title(a, w)}>{fmt_n(a["totals"][w])}</td>' for w in WCIDS)
        rows.append(f'<tr class="{"shared" if is_shared else ""}"><td>{account_link(a["name"])}</td>'
                    f'<td>{fmt_t(a["last_login"])}</td><td>{ip_link(a["last_ip"])}</td><td class="n">{len(ips)}</td>'
                    f'<td>{e(top["name"]) + " <span class=muted>(level " + str(top["level"]) + ", " + fmt_age(top["age"]) + ")</span>" if top else ""}</td>{cells}</tr>')
    total_cells = "".join(f'<td class="n"><b>{fmt_n(sum(a["totals"][w] for a in accounts))}</b></td>' for w in WCIDS)
    else_cells = "".join(f'<td class="n">{fmt_n(snap["elsewhere"][w])}</td>' for w in WCIDS)
    hidden = len(snap["currencies"]) - len(CURRENCIES)
    body = (f'<p class="muted">{len(accounts)} accounts. Highlighted rows share an IP with another account. '
            f'Click a currency to sort by it. Totals are everything the account owns: carried on its characters, in its My Mule, '
            f'in storage in its houses and in its bank (hover a number for the split). "Elsewhere" is everything else (ground, vendors, unowned houses). '
            f'Tracking {len(snap["currencies"])} currencies (every vendor alternate currency plus pyreals, MMDs and keys); '
            f'{hidden} nobody holds yet are hidden.</p>'
            f'<div class="wrap"><table><tr><th>Account</th><th>Last login</th><th>Last IP</th><th class="n">IPs</th>'
            f'<th>Most played character</th>{head}</tr>{"".join(rows)}'
            f'<tr><td><b>All accounts</b></td><td></td><td></td><td></td><td></td>{total_cells}</tr>'
            f'<tr><td class="muted">Elsewhere</td><td></td><td></td><td></td><td></td>{else_cells}</tr></table></div>')
    if staff:
        links = ", ".join(account_link(snap["accounts"][i]["name"]) for i in sorted(staff, key=lambda i: snap["accounts"][i]["name"].lower()))
        body += f'<p class="muted">Staff accounts, left out of the reports: {links}</p>'
    return page("Accounts", body)


FIND_FORM = ('<form method="get" action="/find" class="filters"><input type="search" name="q" value="{v}" '
             'placeholder="Character or account name" aria-label="Find a character or account" autofocus>'
             '<button type="submit">Find</button></form>')


def find_page(text):
    """Finds the account behind a character name (and accounts by name). Partial, case-insensitive; deleted characters too."""
    text = (text or "").strip()
    body = FIND_FORM.format(v=e(text))
    if not text:
        return page("Find", body + '<p class="muted">Type part of a character or account name. Deleted characters are included.</p>', refresh=False)
    snap = snapshot_or_wait()
    if not snap:
        return page("Find", body + "<p>Waiting for the first snapshot.</p>", refresh=False)
    needle = text.lower().lstrip("+")
    accounts = snap["accounts"]
    hits = sorted((c for c in snap["characters"].values() if c["name"] and needle in c["name"].lower().lstrip("+")),
                  key=lambda c: (c["name"].lower().lstrip("+") != needle, c["deleted"], c["name"].lower()))[:200]
    rows = []
    for c in hits:
        a = accounts.get(c["account"])
        rows.append(f'<tr><td>{e(c["name"])}{" <span class=muted>(deleted)</span>" if c["deleted"] else ""}</td>'
                    f'<td class="n">{c["level"]}</td><td class="n">{fmt_age(c["age"])}</td>'
                    f'<td>{account_link(a["name"]) if a else "<span class=muted>account " + e(c["account"]) + "</span>"}</td>'
                    f'<td>{fmt_t(a["last_login"]) if a else ""}</td><td>{ip_link(a["last_ip"]) if a else ""}</td></tr>')
    acct_hits = sorted((a for a in accounts.values() if needle in (a["name"] or "").lower()), key=lambda a: a["name"].lower())[:50]
    body += (f'<h2>Characters ({len(hits)}{"+" if len(hits) == 200 else ""})</h2>'
             + (f'<div class="wrap"><table><tr><th>Character</th><th class="n">Level</th><th class="n">Played</th><th>Account</th>'
                f'<th>Last login</th><th>Last IP</th></tr>{"".join(rows)}</table></div>' if rows else '<p class="muted">No characters match.</p>'))
    if acct_hits:
        body += (f'<h2>Accounts named like that ({len(acct_hits)})</h2><p>'
                 + ", ".join(account_link(a["name"]) for a in acct_hits) + '</p>')
    body += '<p class="muted">From the last snapshot (up to a few minutes old); a character made since then shows up after the next one.</p>'
    return page("Find", body, refresh=False)


def account_page(name):
    snap = snapshot_or_wait()
    a = next((x for x in snap["accounts"].values() if x["name"] == name), None) if snap else None
    if not a:
        return page("Account", f"<p>No account named {e(name)} in the last snapshot.</p>")
    CURRENCIES = [(w, label) for w, label in snap["currencies"] if a["totals"][w]]
    WCIDS = [w for w, _ in CURRENCIES]
    info = (f'<p>Access level {e(a["level"])}. Created {fmt_t(a["created"])} from {ip_link(a["created_ip"])}. '
            f'Logins: {e(a["logins"])}. Last login {fmt_t(a["last_login"])} from {ip_link(a["last_ip"])}.'
            f'{" <b class=err>Banned " + fmt_t(a["banned"]) + "</b>" if a["banned"] else ""}</p>')
    head = "".join(f'<th class="n">{e(label)}</th>' for _, label in CURRENCIES)
    crow = []
    for c in sorted(a["characters"], key=lambda c: -c["age"]):
        cells = "".join(f'<td class="n">{fmt_n(c["holdings"][w])}</td>' for w in WCIDS)
        crow.append(f'<tr><td>{e(c["name"])}{" <span class=muted>(deleted)</span>" if c["deleted"] else ""}</td>'
                    f'<td class="n">{c["level"]}</td><td class="n">{fmt_n(c["xp"])}</td>'
                    f'<td class="n">{fmt_age(c["age"])}</td>{cells}</tr>')
    total = "".join(f'<td class="n"><b>{fmt_n(a["totals"][w])}</b></td>' for w in WCIDS)
    mule = "".join(f'<td class="n">{fmt_n(a["mule"][w])}</td>' for w in WCIDS)
    house = "".join(f'<td class="n">{fmt_n(a["house"][w])}</td>' for w in WCIDS)
    bank = "".join(f'<td class="n">{fmt_n(a["bank"][w])}</td>' for w in WCIDS)
    chars = (f'<h2>Characters (by played time)</h2><div class="wrap"><table><tr><th>Character</th><th class="n">Level</th>'
             f'<th class="n">Total XP</th><th class="n">Played</th>{head}</tr>'
             f'{"".join(crow)}'
             f'<tr><td class="muted">My Mule</td><td></td><td></td><td></td>{mule}</tr>'
             f'<tr><td class="muted">House storage</td><td></td><td></td><td></td>{house}</tr>'
             f'<tr><td class="muted">Bank</td><td></td><td></td><td></td>{bank}</tr>'
             f'<tr><td><b>Total</b></td><td></td><td></td><td></td>{total}</tr></table></div>')
    aid = a["id"]
    lrow = "".join(bank_log_row(snap, r) for r in snap.get("bank_log", []) if r[1] == aid or r[7] == aid)
    banklog = (f'<h2>Bank history (most recent)</h2><div class="wrap"><table><tr><th>When (UTC)</th><th>Account</th><th>Character</th>'
               f'<th>Action</th><th>Currency</th><th class="n">Amount</th><th class="n">Balance after</th><th>Other side</th><th>Details</th></tr>'
               f'{lrow or "<tr><td colspan=9 class=muted>No bank activity in the recent log</td></tr>"}</table></div>')
    irow = []
    for ip, d in sorted(a["ips"].items(), key=lambda kv: str(kv[1]["last"]), reverse=True):
        others = [n for n in snap["ip_accounts"].get(ip, []) if n != a["name"]]
        irow.append(f'<tr class="{"shared" if others else ""}"><td>{ip_link(ip)}</td><td>{fmt_t(d["first"])}</td>'
                    f'<td>{fmt_t(d["last"])}</td><td class="n">{d["logins"]}</td>'
                    f'<td>{", ".join(account_link(n) for n in others)}</td></tr>')
    ips = (f'<h2>IP history (character logins)</h2><div class="wrap"><table><tr><th>IP</th><th>First seen</th><th>Last seen</th>'
           f'<th class="n">Logins</th><th>Other accounts on this IP</th></tr>{"".join(irow) or "<tr><td colspan=5 class=muted>No logins logged yet</td></tr>"}</table></div>')
    db = history_db()
    try:
        hist = db.execute("SELECT ts, wcid, amount FROM history WHERE account = ? ORDER BY ts DESC LIMIT 2000", (a["name"],)).fetchall()
    finally:
        db.close()
    by_ts = {}
    for ts, w, amt in hist:
        by_ts.setdefault(ts, {})[w] = amt
    hrow = "".join(f'<tr><td>{e(ts)}</td>' + "".join(f'<td class="n">{fmt_n(v.get(w, 0))}</td>' for w in WCIDS) + "</tr>"
                   for ts, v in list(by_ts.items())[:200])
    history = (f'<h2>Totals over time (last {HISTORY_DAYS} days, newest first)</h2><div class="wrap"><table><tr><th>Snapshot</th>{head}</tr>'
               f'{hrow or "<tr><td class=muted>No history yet</td></tr>"}</table></div>')
    return page(a["name"], f'<h2>Account {e(a["name"])}</h2>{info}{chars}{banklog}{ips}{history}')


def xp_window(hours, skip=()):
    """XP and played time each character gained in the last `hours`, and XP gained per landblock.

    The baseline is the character's last row before the window (or, if the monitor first saw it inside the window,
    its first row there). Each XP gain between two rows is credited to the landblock of the later row, i.e. where
    the character was saved after earning it."""
    cutoff = (datetime.now() - timedelta(hours=hours)).strftime("%Y-%m-%d %H:%M")
    db = history_db()
    try:
        before = {cid: (xp, age) for cid, xp, age in db.execute("""
            SELECT h.cid, h.xp, h.age FROM char_history h
            JOIN (SELECT cid, MAX(ts) AS mts FROM char_history WHERE ts <= ? GROUP BY cid) m ON h.cid = m.cid AND h.ts = m.mts""", (cutoff,))}
        rows = db.execute("SELECT cid, xp, age, landblock FROM char_history WHERE ts > ? ORDER BY cid, ts", (cutoff,)).fetchall()
    finally:
        db.close()
    gains, spots, prev_cid, prev = {}, {}, None, None
    for cid, xp, age, lb in rows:
        if cid in skip:
            continue
        if cid != prev_cid:
            prev_cid, prev = cid, before.get(cid)
        if prev is not None:
            dxp, dage = max(0, xp - prev[0]), max(0, age - prev[1])
            g = gains.setdefault(cid, [0, 0])
            g[0] += dxp
            g[1] += dage
            if dxp and lb is not None:
                s = spots.setdefault(lb, [0, set()])
                s[0] += dxp
                s[1].add(cid)
        prev = (xp, age)
    return gains, spots


# ---------------------------------------------------------------- wiki contributors

def wiki_contributors():
    """{account_id: (char_id, char_name)} and the set of char ids that finished signing up, or None if ace_wiki
    isn't there (or the monitor user has no access to it yet)."""
    try:
        conn = pymysql.connect(database="ace_wiki", **DB)
        try:
            cur = conn.cursor()
            contrib = {int(a): (int(c), n) for a, c, n in query(cur, "SELECT account_id, char_id, char_name FROM contributor")}
            linked = {int(c) for (c,) in query(cur, "SELECT char_id FROM wiki_user")}
            return contrib, linked
        finally:
            conn.close()
    except Exception as ex:
        print(f"[wiki] contributor list unavailable: {ex}", flush=True)
        return None


def set_contributor(char_id, on):
    """Ticks or unticks a character. One contributor per account: ticking another character replaces the old one."""
    snap = snapshot_or_wait()
    c = snap and snap["characters"].get(char_id)
    if not c or c["deleted"]:
        return
    conn = pymysql.connect(database="ace_wiki", autocommit=True, **DB)
    try:
        cur = conn.cursor()
        if on:
            cur.execute("REPLACE INTO contributor (account_id, char_id, char_name) VALUES (%s, %s, %s)", (c["account"], c["id"], c["name"]))
        else:
            cur.execute("DELETE FROM contributor WHERE char_id = %s", (c["id"],))
    finally:
        conn.close()
    print(f"[wiki] contributor {'added' if on else 'removed'}: {c['name']}", flush=True)


def wiki_cell(snap, c, wiki):
    if wiki is None:
        return '<td class="muted">-</td>'
    contrib, linked = wiki
    mine = contrib.get(c["account"])
    on = bool(mine and mine[0] == c["id"])
    note = ""
    if c["id"] in linked:
        note = " <span class=muted>registered</span>" if on else ' <b title="Registered on the wiki, waiting for you to tick it">registered, waiting</b>'
    if on or c["id"] in linked:     # flag second accounts for the ticked and the waiting
        a = snap["accounts"].get(c["account"])
        ips = (set(a["ips"]) | {a["last_ip"]}) - {""} if a else set()
        by_name = {o["name"]: o["id"] for o in snap["accounts"].values()}
        others = sorted({contrib[by_name[n]][1] for ip in ips for n in snap["ip_accounts"].get(ip, [])
                         if by_name.get(n) not in (None, c["account"]) and by_name[n] in contrib})
        if others:
            note += f' <span class="err" title="Same IP as another contributor\'s account">same IP as {e(", ".join(others))}</span>'
    if mine and not on:
        note += f' <span class=muted title="Ticking this replaces {e(mine[1])}">(account: {e(mine[1])})</span>'
    return (f'<td><form method="post" action="/wiki-contributor" class="inline"><input type="hidden" name="id" value="{c["id"]}">'
            f'<input type="hidden" name="on" value="{0 if on else 1}">'
            f'<input type="checkbox" aria-label="Wiki contributor: {e(c["name"])}" onchange="this.form.submit()"{" checked" if on else ""}>'
            f'<noscript><button>{"Remove" if on else "Add"}</button></noscript></form>{note}</td>')


def levels_page(sort, hours):
    snap = snapshot_or_wait()
    if not snap:
        return page("Levels", "<p>Waiting for the first snapshot.</p>")
    hours = int(hours) if hours and hours.isdigit() and int(hours) in WINDOWS else 24
    sort = sort if sort in ("level", "gain", "rate", "played") else "level"
    staff = snap.get("staff", set())
    gains, spots = xp_window(hours, {cid for cid, c in snap["characters"].items() if c["account"] in staff})
    wiki = wiki_contributors()
    rows = []
    for c in snap["characters"].values():
        if c["deleted"] or c["account"] in staff:
            continue
        a = snap["accounts"].get(c["account"])
        gxp, gage = gains.get(c["id"], (0, 0))
        rate = gxp * 3600 // gage if gage >= 600 else None
        rows.append((c, a, gxp, gage, rate))
    keys = {"level": lambda r: (-r[0]["level"], -r[0]["xp"]), "gain": lambda r: (-r[2], -r[0]["level"]),
            "rate": lambda r: (-(r[4] or 0), -r[2]), "played": lambda r: (-r[0]["age"], -r[0]["level"])}
    rows.sort(key=keys[sort])
    link = lambda s, h, label: f'<a href="/levels?sort={s}&hours={h}">{label}</a>'
    win = " ".join(f"<b>{h}h</b>" if h == hours else link(sort, h, f"{h}h") for h in WINDOWS)
    out = []
    for c, a, gxp, gage, rate in rows:
        admin = a and (a["level"] or 0) > 0
        out.append(f'<tr><td>{e(c["name"])}{" <span class=muted>(admin)</span>" if admin else ""}</td>'
                   f'<td>{account_link(a["name"]) if a else ""}</td><td class="n">{c["level"]}</td><td class="n">{fmt_n(c["xp"])}</td>'
                   f'<td class="n">{fmt_age(c["age"])}</td><td class="n">{fmt_n(gxp)}</td>'
                   f'<td class="n">{fmt_age(gage) if gage else ""}</td><td class="n">{fmt_n(rate) if rate else ""}</td>'
                   f'<td>{fmt_lb(c["landblock"])}</td>{wiki_cell(snap, c, wiki)}</tr>')
    th = lambda s, label: f'<th class="n">{link(s, hours, label) if s != sort else "<u>" + label + "</u>"}</th>'
    table = (f'<div class="wrap"><table><tr><th>Character</th><th>Account</th>{th("level", "Level")}<th class="n">Total XP</th>'
             f'{th("played", "Played")}{th("gain", f"XP last {hours}h")}<th class="n">Played last {hours}h</th>'
             f'{th("rate", "XP per hour played")}<th>Last saved at</th><th>Wiki</th></tr>'
             f'{"".join(out) or "<tr><td colspan=10 class=muted>No characters</td></tr>"}</table></div>')
    srows = "".join(f'<tr><td>{fmt_lb(lb)}</td><td class="n">{fmt_n(x)}</td><td class="n">{len(cs)}</td>'
                    f'<td>{e(", ".join(sorted(snap["characters"][i]["name"] for i in cs if i in snap["characters"])[:12]))}</td></tr>'
                    for lb, (x, cs) in sorted(spots.items(), key=lambda kv: -kv[1][0])[:30])
    spot = (f'<h2>Where XP was earned, last {hours}h (top 30 landblocks)</h2><div class="wrap"><table><tr><th>Landblock</th>'
            f'<th class="n">XP gained</th><th class="n">Characters</th><th>Who</th></tr>'
            f'{srows or "<tr><td colspan=4 class=muted>No XP gains recorded in this window yet</td></tr>"}</table></div>')
    body = (f'<p class="muted">Window: {win}. Click a column to sort. "XP per hour played" divides the XP gained in the window '
            f'by the time played in it (shown once a character played 10+ minutes in the window): an unusually high value '
            f'next to others at the same level is the thing to look at. Gains are measured between snapshots and credited '
            f'to the landblock where the character was next saved, so they lag the game by a few minutes. Landblocks '
            f'are the first four hex digits of a location (0xB54A is the start of @teleloc 0xB54A002C).</p>'
            f'<p class="muted"><b>Wiki</b>: tick the one character per player who may edit the wiki (one per account; ticking '
            f'another character on the same account replaces it, and unticking takes editing away right away). '
            f'Players register a character on the wiki first; "registered, waiting" marks the ones waiting for you to tick them. '
            f'"same IP as" flags a second account of the same person.'
            f'{"" if wiki is not None else " <span class=err>The wiki database isn&#x27;t reachable, so this column is off.</span>"}</p>{table}{spot}')
    return page("Levels", body)


def allegiances_page():
    snap = snapshot_or_wait()
    if not snap:
        return page("Allegiances", "<p>Waiting for the first snapshot.</p>")
    staff = snap.get("staff", set())
    live = {cid: c for cid, c in snap["characters"].items() if not c["deleted"] and c["account"] not in staff}
    children = {}
    for c in live.values():
        if c.get("patron") in live:
            children.setdefault(c["patron"], []).append(c)
    roots = [c for c in live.values() if c.get("patron") not in live and c["id"] in children]

    def subtree(c):
        out = [c]
        for k in children.get(c["id"], []):
            out += subtree(k)
        return out

    def acct(c):
        a = snap["accounts"].get(c["account"])
        return account_link(a["name"]) if a else ""

    def tree(c):
        kids = sorted(children.get(c["id"], []), key=lambda k: (-len(subtree(k)), -k["level"]))
        inner = "".join(tree(k) for k in kids)
        return (f'<li>{e(c["name"])} <span class="muted">level {c["level"]}</span> {acct(c)}'
                + (f'<ul class="tree">{inner}</ul>' if inner else "") + "</li>")

    rows, blocks = [], []
    for r in sorted(roots, key=lambda r: -len(subtree(r))):
        members = subtree(r)
        accounts = {m["account"] for m in members}
        wl = r["id"] in snap["whitelist"]
        flag = '<span class="yes">Yes</span>' if wl else '<span class="no">No</span>'
        rows.append(f'<tr><td>{e(r["name"])}</td><td>{acct(r)}</td><td>{flag}</td><td class="n">{len(members)}</td>'
                    f'<td class="n">{len(accounts)}</td><td class="n">{max(m["level"] for m in members)}</td>'
                    f'<td class="n">{sum(m["level"] for m in members) // len(members)}</td></tr>')
        blocks.append(f'<details><summary><b>{e(r["name"])}</b> ({len(members)} characters, {len(accounts)} accounts) '
                      f'whitelisted: {flag}</summary><ul class="tree">{tree(r)}</ul></details>')
    stale = [w for w in snap["whitelist"] if w not in live or live[w].get("patron") in live]
    note = ""
    if stale:
        names = ", ".join(e(live[w]["name"]) if w in live else f"#{w} (deleted or unknown)" for w in stale)
        note = f'<p class="muted">Whitelisted IDs that are no longer a monarch: {names}</p>'
    body = (f'<p class="muted">Every allegiance with at least one vassal, largest first. "Whitelisted" means the monarch is on '
            f'town_control_alleglist (add with /addwhitelist name), so the allegiance can take part in Town Control. '
            f'Server settings are saved to the database every 5 minutes, so a new whitelist entry can take up to '
            f'15 minutes to show here. Click an allegiance below to see its tree.</p>{note}'
            f'<div class="wrap"><table><tr><th>Monarch</th><th>Account</th><th>Whitelisted</th><th class="n">Characters</th>'
            f'<th class="n">Accounts</th><th class="n">Highest level</th><th class="n">Average level</th></tr>'
            f'{"".join(rows) or "<tr><td colspan=7 class=muted>No allegiances yet</td></tr>"}</table></div>'
            f'<h2>Trees</h2>{"".join(blocks)}')
    return page("Allegiances", body)


def top_page():
    snap = snapshot_or_wait()
    if not snap:
        return page("Top holders", "<p>Waiting for the first snapshot.</p>")
    parts = ['<p class="muted">Ranked by account: carried on its characters + its My Mule + its house storage + its bank, so moving things into '
             'storage does not hide anyone. The character shown is the one carrying the most.</p>']
    for w, label in shown(snap):
        top = sorted((a for a in snap["accounts"].values() if a["totals"][w] > 0 and a["id"] not in snap.get("staff", ())), key=lambda a: -a["totals"][w])[:15]
        rows = "".join(f'<tr><td>{account_link(a["name"])}</td><td>{e(a["holders"][w]["name"]) if a["holders"].get(w) else ""}</td>'
                       f'<td class="n">{fmt_n(a["carried"][w])}</td><td class="n">{fmt_n(a["mule"][w])}</td>'
                       f'<td class="n">{fmt_n(a["house"][w])}</td><td class="n">{fmt_n(a["bank"][w])}</td><td class="n"><b>{fmt_n(a["totals"][w])}</b></td></tr>' for a in top)
        parts.append(f'<h2>{e(label)}</h2><div class="wrap"><table><tr><th>Account</th><th>Carried most by</th><th class="n">Carried</th>'
                     f'<th class="n">My Mule</th><th class="n">House</th><th class="n">Bank</th><th class="n">Total</th></tr>'
                     f'{rows or "<tr><td colspan=7 class=muted>Nobody holds any</td></tr>"}</table></div>')
    return page("Top holders", "".join(parts))


BANK_NAMES = {"pyreals": "Pyreals", "pk_trophies": "PK Trophies", "luminance": "Luminance", "key_darkbeat": "Darkbeat Key",
              "key_hera": "Hera Key", "key_skeleton": "Shimmering Skeleton Key"}


def bank_log_row(snap, r):
    when, aid, cname, action, code, amount, balance, other_aid, other_name, details = r
    acct = snap["accounts"].get(aid)
    other = snap["accounts"].get(other_aid) if other_aid else None
    big = action in ("send", "receive", "admin") or abs(int(amount or 0)) >= (1_000_000 if code == "pyreals" else 100)
    return (f'<tr class="{"changed" if big else ""}"><td>{fmt_t(when)}</td><td>{account_link(acct["name"]) if acct else e(aid)}</td>'
            f'<td>{e(cname)}</td><td>{e(action)}</td><td>{e(BANK_NAMES.get(code, code))}</td>'
            f'<td class="n">{int(amount):+,}</td><td class="n">{int(balance):,}</td>'
            f'<td>{(e(other_name) + " (" + account_link(other["name"]) + ")") if other else e(other_name)}</td>'
            f'<td class="wrapd">{e(details)}</td></tr>')


def bank_page():
    snap = snapshot_or_wait()
    if not snap:
        return page("Bank", "<p>Waiting for the first snapshot.</p>")
    codes = list(BANK_NAMES.items())
    banked = [a for a in snap["accounts"].values() if a["id"] not in snap.get("staff", ()) and any(a["bank"][BANK_CODES[c]] for c, _ in codes)]
    banked.sort(key=lambda a: (-a["bank"][273], a["name"].lower()))
    head = "".join(f'<th class="n">{e(n)}</th>' for _, n in codes)
    rows = "".join(f'<tr><td>{account_link(a["name"])}</td>' + "".join(f'<td class="n">{fmt_n(a["bank"][BANK_CODES[c]])}</td>' for c, _ in codes) + "</tr>"
                   for a in banked)
    totals = "".join(f'<td class="n"><b>{fmt_n(sum(a["bank"][BANK_CODES[c]] for a in banked))}</b></td>' for c, _ in codes)
    balances = (f'<h2>Balances ({len(banked)} accounts)</h2><div class="wrap"><table><tr><th>Account</th>{head}</tr>{rows}'
                f'<tr><td><b>All accounts</b></td>{totals}</tr></table></div>')
    log = "".join(bank_log_row(snap, r) for r in snap.get("bank_log", []) if r[1] not in snap.get("staff", ()))
    history = (f'<h2>Recent bank activity (last {len(snap.get("bank_log", []))} entries, newest first)</h2>'
               f'<p class="muted">Highlighted: sends, receives, admin changes, and changes of 1,000,000+ pyreals or 100+ of anything else.</p>'
               f'<div class="wrap"><table><tr><th>When (UTC)</th><th>Account</th><th>Character</th><th>Action</th><th>Currency</th>'
               f'<th class="n">Amount</th><th class="n">Balance after</th><th>Other side</th><th>Details</th></tr>'
               f'{log or "<tr><td colspan=9 class=muted>No bank activity yet</td></tr>"}</table></div>')
    return page("Bank", balances + history)


def ips_page():
    snap = snapshot_or_wait()
    if not snap:
        return page("Shared IPs", "<p>Waiting for the first snapshot.</p>")
    shared = sorted(((ip, n) for ip, n in snap["ip_accounts"].items() if len(n) > 1), key=lambda x: -len(x[1]))
    rows = "".join(f'<tr><td>{ip_link(ip)}</td><td class="n">{len(n)}</td><td>{", ".join(account_link(x) for x in n)}</td></tr>' for ip, n in shared)
    return page("Shared IPs", f'<h2>IPs used by more than one account</h2><div class="wrap"><table><tr><th>IP</th><th class="n">Accounts</th><th>Accounts</th></tr>'
                f'{rows or "<tr><td colspan=3 class=muted>None</td></tr>"}</table></div>')


def ip_page(addr):
    snap = snapshot_or_wait()
    names = snap["ip_accounts"].get(addr, []) if snap else []
    rows = "".join(f"<li>{account_link(n)}</li>" for n in names)
    return page(addr, f"<h2>IP {e(addr)}</h2><p>Accounts that logged in from it:</p><ul>{rows or '<li class=muted>None</li>'}</ul>")


# ---------------------------------------------------------------- settings

CATALOG_FILE = os.path.join(os.path.dirname(os.path.abspath(__file__)), "settings_catalog.json")
SECRET_WORDS = ("webhook", "key", "token", "password", "secret", "proxycheck")
SETTING_TABLES = (("bool", "config_properties_boolean", "value + 0"), ("long", "config_properties_long", "value"),
                  ("double", "config_properties_double", "value"), ("string", "config_properties_string", "value"))
COMMANDS = {"bool": ("modifybool", "fetchbool"), "long": ("modifylong", "fetchlong"),
            "double": ("modifydouble", "fetchdouble"), "string": ("modifystring", "fetchstring")}


LIVE_SOURCE = os.environ.get("PROPERTY_MANAGER_FILE", "/app/PropertyManager.cs")
_catalog_cache = {"mtime": None, "catalog": None}


def load_catalog():
    """The settings list. Built straight from the server's PropertyManager.cs when it's mounted into the container (so a
    new setting shows up as soon as the code is pulled, with nothing to regenerate); otherwise settings_catalog.json."""
    try:
        mtime = os.path.getmtime(LIVE_SOURCE)
        if _catalog_cache["mtime"] != mtime:
            import make_settings_catalog
            with open(LIVE_SOURCE, encoding="utf-8") as f:
                catalog = make_settings_catalog.build(f.read())
            if catalog["settings"]:
                _catalog_cache.update(mtime=mtime, catalog=catalog)
        if _catalog_cache["catalog"]:
            return _catalog_cache["catalog"]
    except Exception:
        pass
    try:
        with open(CATALOG_FILE, encoding="utf-8") as f:
            return json.load(f)
    except OSError:
        return {"areas": [], "settings": []}


COMMAND_SOURCE = os.environ.get("COMMAND_HANDLER_DIR", "/app/Handlers")
_command_cache = {"stamp": None, "commands": []}


def load_commands():
    """Every admin command (Advocate and up), read from the server's command handler files (re-read when they change)."""
    try:
        stamp = max(os.path.getmtime(os.path.join(COMMAND_SOURCE, f)) for f in os.listdir(COMMAND_SOURCE) if f.endswith(".cs"))
        if _command_cache["stamp"] != stamp:
            import make_command_catalog
            _command_cache.update(stamp=stamp, commands=[c for c in make_command_catalog.build(COMMAND_SOURCE) if c["level"] != "Player"])
    except Exception:
        pass
    return _command_cache["commands"]


def commands_section():
    cmds = load_commands()
    if not cmds:
        return ('<h2 id="commands">Admin commands</h2><p class="muted">The command list isn\'t available: the server\'s Command/Handlers folder '
                'isn\'t mounted (see compose.yml).</p>')
    levels = ["Admin", "Developer", "Envoy", "Sentinel", "Advocate"]
    rows = []
    for c in cmds:
        names = "".join(f'<br><code>@{e(a)}</code>' for a in c["aliases"])
        usage = f'<div class="muted wrapd">{e(c["usage"])}</div>' if c["usage"] else ""
        text = (c["name"] + " " + " ".join(c["aliases"]) + " " + c["desc"] + " " + c["usage"]).lower()
        console = "<br><span class=muted>console</span>" if c["console"] else ""
        rows.append(f'<tr class="c" data-level="{e(c["level"])}" data-text="{e(text)}">'
                    f'<td><code>@{e(c["name"])}</code>{names}</td><td>{e(c["level"])}{console}</td>'
                    f'<td class="wrapd">{e(c["desc"]) or "<span class=muted>(no description)</span>"}{usage}</td><td class="muted">{e(c["file"])}</td></tr>')
    opts = "".join(f"<option>{lv}</option>" for lv in levels)
    return f"""<h2 id="commands">Admin commands ({len(cmds)})</h2>
<p class="muted">Every command above player level, read from the server code (so it matches what's pulled on this machine). A level can use its own commands and every level below it: Admin &gt; Developer &gt; Envoy &gt; Sentinel &gt; Advocate. "console" means the server console only. Type them with @ or /.</p>
<div class="filters"><input id="cq" type="search" placeholder="Search commands" aria-label="Search commands">
<select id="cl" aria-label="Level"><option value="">All levels</option>{opts}</select> <span id="ccnt" class="muted"></span></div>
<div class="wrap"><table id="ct"><thead><tr><th>Command</th><th>Level</th><th>What it does</th><th>File</th></tr></thead><tbody>{"".join(rows)}</tbody></table></div>
<script>
(function(){{
  var q=document.getElementById('cq'), l=document.getElementById('cl'), cnt=document.getElementById('ccnt');
  function run(){{
    var words=q.value.toLowerCase().split(/\\s+/).filter(Boolean), n=0;
    document.querySelectorAll('#ct tr.c').forEach(function(tr){{
      var ok=(!l.value||tr.dataset.level===l.value)&&words.every(function(w){{return tr.dataset.text.indexOf(w)>=0;}});
      tr.hidden=!ok; if(ok)n++;
    }});
    cnt.textContent=n+' shown';
  }}
  [q,l].forEach(function(el){{el.addEventListener('input',run);}}); run();
}})();
</script>"""


def live_settings():
    """Every setting stored in ace_shard (read fresh on each page load). Settings never changed in game are not stored."""
    stored = {}
    conn = pymysql.connect(database="ace_shard", **DB)
    try:
        with conn.cursor() as cur:
            for typ, table, col in SETTING_TABLES:
                for key, value in query(cur, f"SELECT `key`, {col} FROM {table}"):
                    stored[key] = (typ, value)
            # A change saved on the admin page is in effect within about 5 seconds, but the game server
            # writes its settings tables only every 5 minutes. Until then the newest change sent from
            # the page (applied, or still waiting for the server) is the value in use, so show that.
            try:
                for key, typ, value in query(cur, "SELECT `key`, type, value FROM settings_request "
                                                  "WHERE status IN ('applied', 'pending') AND requested_At > UTC_TIMESTAMP() - INTERVAL 6 MINUTE ORDER BY id"):
                    stored[key] = (typ, value)
            except Exception:
                pass  # no settings_request table yet (README.md setup step)
    finally:
        conn.close()
    return stored


def norm(typ, value):
    """A value as text, the same way for stored values and catalog defaults, so they can be compared."""
    if value is None:
        return ""
    if typ == "bool":
        return "true" if str(value).lower() in ("1", "true") else "false"
    if typ == "double":
        try:
            return f"{float(value):g}"
        except ValueError:
            return str(value)
    return str(value)


def settings_page():
    cat = load_catalog()
    try:
        stored = live_settings()
        err = ""
    except Exception as ex:
        stored, err = {}, f'<p class="err">Could not read the live settings: {e(ex)}</p>'
    known = {r["key"] for r in cat["settings"]}
    changed_count = 0
    rows = []
    last_area = None
    for r in cat["settings"]:
        key, typ = r["key"], r["type"]
        secret = typ == "string" and any(w in key for w in SECRET_WORDS)
        default = norm(typ, r["default"])
        in_db = key in stored
        current = norm(typ, stored[key][1]) if in_db else default
        changed = in_db and current != default
        changed_count += changed
        if secret:
            shown_cur = "set" if current else "(empty)"
            shown_def = "(empty)" if not default else "hidden"
        else:
            shown_cur = current if current != "" else "(empty)"
            shown_def = default if default != "" else "(empty)"
        if r["area"] != last_area:
            rows.append(f'<tr class="area"><th colspan="5">{e(r["area"])}</th></tr>')
            last_area = r["area"]
        mod, fetch = COMMANDS[typ]
        cmd = f"@{fetch} {key}" + ("" if secret else f"<br>@{mod} {key} <i>value</i>")
        tags = (' <span class="muted">JawnTide</span>' if r["jawntide"] else "")
        rows.append(
            f'<tr class="s{" changed" if changed else ""}" data-area="{e(r["area"])}" data-changed="{1 if changed else 0}" '
            f'data-text="{e((key + " " + r["desc"]).lower().replace("_", " "))}">'
            f'<td><code>{e(key)}</code>{tags}<br><span class="muted">{typ}</span></td>'
            f'<td class="n"><b>{e(shown_cur)}</b></td><td class="n muted">{e(shown_def)}</td>'
            f'<td class="wrapd">{e(r["desc"])}</td><td><code>{cmd}</code></td></tr>')
    extra = sorted(k for k in stored if k not in known)
    extra_html = ""
    if extra:
        items = "".join(f"<li><code>{e(k)}</code> ({stored[k][0]})</li>" for k in extra)
        extra_html = (f"<h2>Stored but no longer used ({len(extra)})</h2><p class=muted>Settings saved in the database that "
                      f"the server code no longer has. They do nothing.</p><ul>{items}</ul>")
    areas = "".join(f'<option>{e(a)}</option>' for a in cat["areas"])
    body = f"""<h2>Server settings</h2>
<p class="muted">{len(cat["settings"])} settings an admin can change in game. <b>Current</b> is the live value read from the database just now; highlighted rows differ from the default ({changed_count}).
Change with <code>@modifybool</code>, <code>@modifylong</code>, <code>@modifydouble</code> or <code>@modifystring</code>; a change made in game is saved to the database within 5 minutes, so wait 5 minutes before a restart. Secret values are hidden.</p>
{err}
<div class="filters"><input id="q" type="search" placeholder="Search names and descriptions" aria-label="Search settings">
<select id="area" aria-label="Area"><option value="">All areas</option>{areas}</select>
<label><input id="chg" type="checkbox"> Changed from default only</label> <span id="cnt" class="muted"></span></div>
<p><a href="#commands">Admin commands ↓</a></p>
<div class="wrap"><table id="t"><thead><tr><th>Setting</th><th class="n">Current</th><th class="n">Default</th><th>What it does</th><th>Commands</th></tr></thead>
<tbody>{"".join(rows)}</tbody></table></div>
{extra_html}
{commands_section()}
<script>
(function(){{
  var q=document.getElementById('q'), a=document.getElementById('area'), c=document.getElementById('chg'), cnt=document.getElementById('cnt');
  function run(){{
    var words=q.value.toLowerCase().replace(/_/g,' ').split(/\\s+/).filter(Boolean), n=0, seen={{}};
    document.querySelectorAll('#t tr.s').forEach(function(tr){{
      var ok=(!a.value||tr.dataset.area===a.value)&&(!c.checked||tr.dataset.changed==='1')&&words.every(function(w){{return tr.dataset.text.indexOf(w)>=0;}});
      tr.hidden=!ok; if(ok){{n++; seen[tr.dataset.area]=1;}}
    }});
    document.querySelectorAll('#t tr.area').forEach(function(tr){{ tr.hidden=!seen[tr.textContent]; }});
    cnt.textContent=n+' shown';
  }}
  [q,a,c].forEach(function(el){{el.addEventListener('input',run);}}); run();
}})();
</script>"""
    return page("Settings", body, refresh=False)


# Settings that change how casting reacts to movement, turning and position (all live, changeable in game).
CASTING_SETTINGS = [
    ("spellcast_max_angle", "How far off-target (degrees) a caster may face and still RELEASE the spell; outside it the server turns them first. Retail was about 20."),
    ("spellcast_start_max_angle", "How far off-target (degrees) a caster may face and still START a cast (windup) without the server turning them first. Above 5, a caster within it skips the first turn (GDLE feel). Below 0 = same as spellcast_max_angle."),
    ("spellcast_recoil_queue", "true lets a player queue the next spell during the recoil animation of the last one (faster chain-casting)."),
    ("spellcast_release_requires_stop", "When the server is holding a spell for a turn: false (default) releases it as soon as the caster faces within the release angle, even while moving; true also waits until the caster has completely stopped (the old behavior, which could leave spells hanging for mages who keep moving)."),
    ("turnto_use_heading_stealth", "Packet used for the automatic turn toward the target while casting; true hides the target from war-detect plugins. Timing is unchanged."),
    ("persist_movement", "true keeps a player's own turns and sidesteps going through server-driven actions such as the cast turn. Retail did not."),
    ("client_movement_formula", "How the server applies the player's own movement, which affects how movement and turning line up with casting."),
    ("enforce_player_movement", "Server-side verification of player movement (anti-cheat); applies while casting too."),
    ("jump_limit", "Jumps allowed inside jump_second_timer before a penalty; limits jump-casting tricks."),
    ("jump_second_timer", "Window in seconds for jump_limit."),
    ("jump_penalty_length", "Seconds of penalty after going over jump_limit."),
    ("require_spell_comps", "false means no spell components are needed to cast."),
    ("safe_spell_comps", "true means spell components are never burned."),
]

# Fixed in the server code (Source/ACE.Server/WorldObjects/Player_Magic.cs, Player_Tick.cs); changing them needs a code change and deploy.
CASTING_FIXED = [
    ("Windup_MaxMove", "6.0 m", "A red player who ends up more than 6 m from where the cast started fizzles: \"Your movement disrupted spell casting!\". Mana and components are still used. White players are exempt."),
    ("CastSpeed", "2.0", "Animation speed of the windup and the first half of the cast motion (from retail). Higher is faster for everyone."),
    ("Recoil delay", "1.0 s", "Wait after a cast when there is no recoil animation (marked in the code as a guess at retail timing)."),
    ("Fast-tick casting", "red players only", "Red players use the retail-accurate, tick-based casting and turning; white players use ACE's older, simpler path."),
    ("Spell range at release", "base range + skill x range factor, capped at outdoor radar range", "The target must still be in range when the spell releases, so moving apart during the cast can put it out of range."),
    ("Stance change or death", "cancels the cast", "Switching combat mode or dying ends the cast."),
]


def casting_page():
    cat = {r["key"]: r for r in load_catalog()["settings"]}
    try:
        stored = live_settings()
        err = ""
    except Exception as ex:
        stored, err = {}, f'<p class="err">Could not read the live settings: {e(ex)}</p>'
    rows = []
    for key, what in CASTING_SETTINGS:
        r = cat.get(key)
        if not r:
            continue
        typ = r["type"]
        default = norm(typ, r["default"])
        current = norm(typ, stored[key][1]) if key in stored else default
        changed = key in stored and current != default
        mod, fetch = COMMANDS[typ]
        rows.append(f'<tr class="{"changed" if changed else ""}"><td><code>{e(key)}</code><br><span class="muted">{typ}</span></td>'
                    f'<td class="n"><b>{e(current)}</b></td><td class="n muted">{e(default)}</td><td class="wrapd">{e(what)}</td>'
                    f'<td><code>@{fetch} {e(key)}<br>@{mod} {e(key)} <i>value</i></code></td></tr>')
    fixed = "".join(f'<tr><td><code>{e(n)}</code></td><td><b>{e(v)}</b></td><td class="wrapd">{e(w)}</td></tr>' for n, v, w in CASTING_FIXED)
    body = f"""<h2>Casting and movement</h2>
<p class="muted">Everything that changes how spell casting reacts to moving, turning and position. <b>Current</b> is the live value read from the database just now; highlighted rows differ from the default.</p>
{err}
<div class="wrap"><table><thead><tr><th>Live setting</th><th class="n">Current</th><th class="n">Default</th><th>What it does</th><th>Commands</th></tr></thead><tbody>{"".join(rows)}</tbody></table></div>
<h2>Fixed in the server code</h2>
<p class="muted">Not settings: changing these needs a code change and a deploy.</p>
<div class="wrap"><table><thead><tr><th>Rule</th><th>Value</th><th>What it does</th></tr></thead><tbody>{fixed}</tbody></table></div>"""
    return page("Casting", body, refresh=False)


# ---------------------------------------------------------------- PvP damage settings and the Target Drudge

# Every setting about damage: the whole "PvP damage tuning" area plus any other bool/long/double whose name is about damage.
DAMAGE_RX = re.compile(r"dmg|damage|crit|armor|resist|rending|slayer|absorb|cleav")
EDIT_PASSWORD = os.environ.get("MONITOR_EDIT_PASSWORD", "")

# Signing in: a correct edit password gives the browser a signed pass (a cookie) for SIGN_IN_DAYS, so the password
# is typed once and not for every save. The pass holds an expiry time and the name to show in Recent changes, and
# is signed with a key made from the edit password: changing MONITOR_EDIT_PASSWORD cancels every pass.
SIGN_IN_COOKIE = "jt_edit"
SIGN_IN_DAYS = 30


def _pass_key():
    return hashlib.sha256(("jawntide-monitor-edit|" + EDIT_PASSWORD).encode()).digest()


def make_pass(name):
    """The cookie value for a signed-in browser."""
    expires = int(time.time()) + SIGN_IN_DAYS * 86400
    who = base64.urlsafe_b64encode((name or "admin page")[:64].encode()).decode().rstrip("=")
    body = f"{expires}.{who}"
    sig = hmac.new(_pass_key(), body.encode(), hashlib.sha256).hexdigest()
    return f"{body}.{sig}"


def read_pass(cookie_header):
    """The signed-in name from a Cookie header, or None when there is no valid, unexpired pass."""
    if not EDIT_PASSWORD or not cookie_header:
        return None
    for part in cookie_header.split(";"):
        k, _, v = part.strip().partition("=")
        if k != SIGN_IN_COOKIE:
            continue
        bits = v.split(".")
        if len(bits) != 3:
            return None
        body = f"{bits[0]}.{bits[1]}"
        good = hmac.new(_pass_key(), body.encode(), hashlib.sha256).hexdigest()
        if not hmac.compare_digest(good.encode(), bits[2].encode()):
            return None
        try:
            if int(bits[0]) < time.time():
                return None
            return base64.urlsafe_b64decode(bits[1] + "=" * (-len(bits[1]) % 4)).decode("utf-8", "replace") or "admin page"
        except Exception:
            return None
    return None


def pass_cookie(value, days=SIGN_IN_DAYS):
    """A Set-Cookie value. days=0 removes the pass."""
    return f"{SIGN_IN_COOKIE}={value}; Path=/; Max-Age={days * 86400}; HttpOnly; SameSite=Strict"


def password_ok(form):
    return bool(EDIT_PASSWORD) and hmac.compare_digest(form.get("password", [""])[0].encode(), EDIT_PASSWORD.encode())


def damage_settings(cat):
    return [r for r in cat["settings"] if r["type"] != "string" and (r["area"] in ("PvP damage tuning", "Arena PvP damage tuning") or DAMAGE_RX.search(r["key"]))]


def shard_rows(sql, args=None):
    conn = pymysql.connect(database="ace_shard", **DB)
    try:
        with conn.cursor() as cur:
            return query(cur, sql, args)
    finally:
        conn.close()


PVP_KINDS = [("hw", "Heavy"), ("lw", "Light"), ("fw", "Finesse"), ("2h", "Two Handed"), ("bow", "Bow"), ("xbow", "Crossbow"),
             ("tw", "Thrown"), ("war", "War Magic"), ("void", "Void Magic")]
PVP_EFFECTS = [("ar", "Armor Rending"), ("cb", "Crippling Blow"), ("cs", "Critical Strike"), ("hollow", "Hollow"), ("phantom", "Phantom"),
               ("crit", "Crits"), ("multi", "Multi-strike"), ("ua", "Unarmed")]


def pvp_tags(key):
    """(weapon or magic type, effects) a damage setting is about, read from its name: pvp_dmg_mod_hw_cb_crit -> ("hw", "cb crit").
    The arena twin of a setting gets the same tags. A setting for every weapon (pvp_dmg_mod_ar) has no type."""
    k = key[6:] if key.startswith("arena_") else key
    if k == "pvp_void_hybrid_mod":
        return "void", ""
    if k in ("pvp_cs_critrate_mod", "pvp_cb_critrate_mod"):   # crit chance, every weapon type
        return "", k[4:6] + " crit"
    if k.startswith("pvp_critrate_mod_"):   # crit chance by weapon type: pvp_critrate_mod_hw_cs -> ("hw", "crit cs")
        words = ["crit"] + k[len("pvp_critrate_mod_"):].split("_")
        words = [words[1], words[0]] + words[2:] if words[1] in dict(PVP_KINDS) else words
    elif not k.startswith("pvp_dmg_mod_"):
        return "", ""
    else:
        words = k[len("pvp_dmg_mod_"):].split("_")
    kind = words[0] if words[0] in dict(PVP_KINDS) else ""
    fx = set()
    for w in words[1:] if kind else words:
        if w in ("ar", "cb", "cs", "hollow", "phantom", "crit", "ua"):
            fx.add(w)
        elif w in ("multistrike", "triplestrike"):  # "rend" (element rending on Bandit Hilt daggers) has no box: it is found by Multi-strike
            fx.add("multi")
    return kind, " ".join(sorted(fx))


def pvp_page(sent, bad, user=None):
    cat = load_catalog()
    try:
        stored = live_settings()
        err = ""
    except Exception as ex:
        stored, err = {}, f'<p class="err">Could not read the live settings: {e(ex)}</p>'
    try:
        recent = shard_rows("SELECT requested_At, requested_By, `key`, value, status, message FROM settings_request ORDER BY id DESC LIMIT 25")
    except Exception as ex:
        recent, err = [], err + f'<p class="err">Could not read settings_request (run the setup step in README.md): {e(ex)}</p>'
    rows, last_area, changed_count, areas = [], None, 0, []
    for r in damage_settings(cat):
        key, typ = r["key"], r["type"]
        default = norm(typ, r["default"])
        current = norm(typ, stored[key][1]) if key in stored else default
        changed = key in stored and current != default
        changed_count += changed
        if r["area"] != last_area:
            areas.append(r["area"])
            rows.append(f'<tr class="area" data-area="{len(areas) - 1}"><th colspan="4">{e(r["area"])}</th></tr>')
            last_area = r["area"]
        if typ == "bool":
            field = (f'<select name="v:{e(key)}" aria-label="{e(key)}"><option{" selected" if current == "true" else ""}>true</option>'
                     f'<option{" selected" if current == "false" else ""}>false</option></select>')
        else:
            field = f'<input name="v:{e(key)}" value="{e(current)}" size="10" inputmode="decimal" aria-label="{e(key)}">'
        kind, fx = pvp_tags(key)
        rows.append(f'<tr class="s{" changed" if changed else ""}" data-area="{len(areas) - 1}" data-kind="{kind}" data-fx="{fx}" data-text="{e((key + " " + r["desc"]).lower().replace("_", " "))}">'
                    f'<td><code>{e(key)}</code><br><span class="muted">{typ}</span></td>'
                    f'<td class="n">{field}<input type="hidden" name="o:{e(key)}" value="{e(current)}"><input type="hidden" name="t:{e(key)}" value="{typ}"></td>'
                    f'<td class="n muted">{e(default)}</td><td class="wrapd">{e(r["desc"])}</td></tr>')
    note = ""
    if sent:
        note = f'<p class="yes">Sent {e(sent)} change(s). The game server applies them within about 5 seconds (see Recent changes).</p>'
    if bad:
        note += f'<p class="err">{e(bad)}</p>'
    if not EDIT_PASSWORD:
        note += '<p class="err">Editing is off: MONITOR_EDIT_PASSWORD is not set (see README.md).</p>'
    hist = "".join(f'<tr><td>{fmt_t(t)}</td><td>{e(b or "")}</td><td><code>{e(k)}</code></td><td class="n">{e(v)}</td>'
                   f'<td class="{"yes" if st == "applied" else "no" if st == "rejected" else "muted"}">{e(st)}</td><td class="muted">{e(m or "")}</td></tr>'
                   for t, b, k, v, st, m in recent)
    if user:
        signed = (f'<form method="post" action="/sign-out" class="filters"><span class="yes">Signed in as {e(user)}: no password needed on this browser.</span> '
                  f'<button>Sign out</button></form>')
        pw_box = ""
    else:
        signed = ""
        pw_box = '<input type="password" name="password" placeholder="Edit password" aria-label="Edit password" autocomplete="current-password">\n'
    group_options = "".join(f'<option value="{i}">{e(a)}</option>' for i, a in enumerate(areas))
    kind_boxes = "".join(f'<label><input type="checkbox" class="fk" value="{k}"> {e(t)}</label> ' for k, t in PVP_KINDS)
    fx_boxes = "".join(f'<label><input type="checkbox" class="ff" value="{k}"> {e(t)}</label> ' for k, t in PVP_EFFECTS)
    body = f"""<h2>PvP damage settings</h2>
<p class="muted">Every server setting about damage, with its live value. Change values and press Save (the edit password is asked for once, then this browser stays signed in for {SIGN_IN_DAYS} days): the game server applies them
within about 5 seconds, exactly like <code>@modifydouble</code> (also posted on the audit channel, except loot and PvP settings). Highlighted rows differ from the default ({changed_count}).
The <b>Arena PvP damage tuning</b> group holds the same settings for inside arenas: -1 means the same as outside, any other value replaces the outside value in every arena match.
The <code>_ua</code> settings tune Unarmed Combat weapons (cestus, katar, nekode and the like) apart from the rest of their class: -1 means the same as the class setting, any other value is used for them in its place.
Measure the effect on a <a href="/dummy">Target Drudge</a>.</p>
{note}{err}
{signed}<form method="post" action="/pvp-set">
<div class="filters"><input id="q" type="search" placeholder="Search names and descriptions" aria-label="Search settings">
<select id="grp" aria-label="Group"><option value="">All groups</option>{group_options}</select>
<label><input id="chg" type="checkbox"> Changed from default only</label> <button type="button" id="clr">Clear filter</button>
{pw_box}<input name="by" placeholder="Your name" aria-label="Your name" size="12" value="{e(user or "")}"> <button>Save changes</button> <span id="cnt" class="muted"></span></div>
<div class="filters"><b>Type:</b> {kind_boxes}</div>
<div class="filters"><b>Effect:</b> {fx_boxes}<span class="muted">Tick any number: a row is shown when it matches one of the ticked types and one of the ticked effects.</span></div>
<div class="wrap"><table id="t"><thead><tr><th>Setting</th><th class="n">Value</th><th class="n">Default</th><th>What it does</th></tr></thead>
<tbody>{"".join(rows)}</tbody></table></div></form>
<h2>Recent changes</h2>
<div class="wrap"><table><thead><tr><th>When (UTC)</th><th>By</th><th>Setting</th><th class="n">Value</th><th>Status</th><th></th></tr></thead><tbody>{hist or '<tr><td colspan="6" class="muted">None yet</td></tr>'}</tbody></table></div>
<script>
(function(){{
  // The filter (search words, group, changed only) is kept in this browser, so it is still set after Save and on the next visit.
  var q=document.getElementById('q'), grp=document.getElementById('grp'), chg=document.getElementById('chg'), cnt=document.getElementById('cnt'), KEY='jt.pvp.filter';
  var boxes=[].slice.call(document.querySelectorAll('input.fk, input.ff'));
  try {{ var f=JSON.parse(localStorage.getItem(KEY)||'{{}}'); q.value=f.q||''; chg.checked=!!f.chg;
        for (var i=0;i<grp.options.length;i++) if (grp.options[i].text===f.grp) grp.selectedIndex=i;
        boxes.forEach(function(b){{ b.checked=((b.className==='fk'?f.kinds:f.fx)||[]).indexOf(b.value)>=0; }}); }} catch(x) {{}}
  function ticked(cls){{ return boxes.filter(function(b){{return b.className===cls && b.checked;}}).map(function(b){{return b.value;}}); }}
  function run(){{
    var words=q.value.toLowerCase().replace(/_/g,' ').split(/\\s+/).filter(Boolean), n=0, seen={{}}, kinds=ticked('fk'), fx=ticked('ff');
    document.querySelectorAll('#t tr.s').forEach(function(tr){{
      var ok=words.every(function(w){{return tr.dataset.text.indexOf(w)>=0;}}) && (!grp.value || tr.dataset.area===grp.value) && (!chg.checked || tr.classList.contains('changed'));
      if (ok && kinds.length) ok=kinds.indexOf(tr.dataset.kind)>=0;
      if (ok && fx.length) {{ var has=tr.dataset.fx.split(' '); ok=fx.some(function(x){{return has.indexOf(x)>=0;}}); }}
      tr.hidden=!ok; if(ok){{ n++; seen[tr.dataset.area]=1; }} }});
    document.querySelectorAll('#t tr.area').forEach(function(tr){{ tr.hidden=!seen[tr.dataset.area]; }});
    cnt.textContent=n+' shown'+((q.value||grp.value||chg.checked||kinds.length||fx.length)?' (filtered)':'');
    try {{ localStorage.setItem(KEY, JSON.stringify({{q:q.value, grp:grp.value?grp.options[grp.selectedIndex].text:'', chg:chg.checked, kinds:kinds, fx:fx}})); }} catch(x) {{}}
  }}
  q.addEventListener('input',run); grp.addEventListener('change',run); chg.addEventListener('change',run);
  boxes.forEach(function(b){{ b.addEventListener('change',run); }});
  document.getElementById('clr').addEventListener('click',function(){{ q.value=''; grp.value=''; chg.checked=false; boxes.forEach(function(b){{ b.checked=false; }}); run(); }});
  q.addEventListener('keydown',function(ev){{ if(ev.key==='Enter') ev.preventDefault(); }}); run();
}})();
</script>"""
    return page("PvP damage", body, refresh=False)


def pvp_set(form, user=None):
    """Queues every changed value as a settings_request row. Returns (count sent, error).
    user is the name from a valid sign-in pass, or None: then the form must carry the edit password."""
    if not EDIT_PASSWORD:
        return 0, "Editing is off: MONITOR_EDIT_PASSWORD is not set."
    if user is None and not password_ok(form):
        return 0, "Wrong edit password. Nothing was changed."
    allowed = {r["key"]: r["type"] for r in damage_settings(load_catalog())}
    by = (form.get("by", [""])[0].strip() or user or "admin page")[:64]
    changes = []
    for name, vals in form.items():
        if not name.startswith("v:"):
            continue
        key = name[2:]
        typ = allowed.get(key)
        new = vals[0].strip()
        if typ is None or new == form.get("o:" + key, [""])[0]:
            continue
        if typ == "double":
            try:
                new = f"{float(new):g}"
            except ValueError:
                return 0, f"{key}: {new} is not a number. Nothing was changed."
        elif typ == "long" and not new.lstrip("-").isdigit():
            return 0, f"{key}: {new} is not a whole number. Nothing was changed."
        elif typ == "bool" and new not in ("true", "false"):
            return 0, f"{key}: must be true or false. Nothing was changed."
        changes.append((by, key, typ, new))
    if changes:
        conn = pymysql.connect(database="ace_shard", autocommit=True, **DB)
        try:
            with conn.cursor() as cur:
                cur.executemany("INSERT INTO settings_request (requested_At, requested_By, `key`, type, value) VALUES (UTC_TIMESTAMP(), %s, %s, %s, %s)", changes)
        finally:
            conn.close()
        print(f"[pvp] {by} queued {len(changes)} setting change(s): {', '.join(k + '=' + v for _, k, _, v in changes)}", flush=True)
    return len(changes), ""


DUMMY_FIELDS = [("armor", "armor", "Armor: body"), ("armor_extremities", "armor_Extremities", "Armor: head, hands, feet"),
                ("melee_defense", "melee_Defense", "Melee defense"), ("missile_defense", "missile_Defense", "Missile defense"),
                ("magic_defense", "magic_Defense", "Magic defense"),
                ("damage_rating", "damage_Rating", "Damage rating"), ("damage_resist_rating", "damage_Resist_Rating", "Damage resist rating"),
                ("crit_damage_rating", "crit_Damage_Rating", "Crit damage rating"),
                ("crit_damage_resist_rating", "crit_Damage_Resist_Rating", "Crit damage resist rating"),
                ("pk_damage_resist_rating", "pk_Damage_Resist_Rating", "PK damage resist rating")]
# Columns the game server adds on its first start with the version that has them (2026-12-28): until then the page
# shows the setup without them.
DUMMY_NEW_COLUMNS = ("damage_Rating", "crit_Damage_Rating")
DUMMY_BUFF_PRESETS = [("keep", "Keep its current buffs"), ("none", "No buffs"),
                      ("pvp7", "pvp7: armor, protections, invulnerability, impregnability, magic resistance (VII)"),
                      ("pvp8", "pvp8: the same at level VIII"),
                      ("pvp7,armor7", "pvp7 + armor7 (Impenetrability and banes VII on the kit, underclothes included)"),
                      ("pvp8,armor8", "pvp8 + armor8 (Impenetrability and banes VIII on the kit, underclothes included)")]


def dummies_section(note):
    """One setup for every Target Drudge (training_dummy row dummy_Guid 0)."""
    dummy_fields = DUMMY_FIELDS
    try:
        try:
            cols = ", ".join(c for _, c, _ in dummy_fields)
            rows = shard_rows(f"SELECT dummy_Guid, {cols}, description, updated_At, worn_Items FROM training_dummy WHERE dummy_Guid = 0")
        except Exception:
            dummy_fields = [f for f in DUMMY_FIELDS if f[1] not in DUMMY_NEW_COLUMNS]
            cols = ", ".join(c for _, c, _ in dummy_fields)
            rows = shard_rows(f"SELECT dummy_Guid, {cols}, description, updated_At, worn_Items FROM training_dummy WHERE dummy_Guid = 0")
            note += ('<p class="muted">Damage rating and crit damage rating appear here after the game server has restarted '
                     'with the version that has them.</p>')
        reqs = shard_rows("SELECT dummy_Guid, requested_At, requested_By, status, message FROM training_dummy_request ORDER BY id DESC LIMIT 20")
    except Exception as ex:
        return (f'<h2>Target Drudge setup</h2><p class="err">Could not read the Target Drudge tables (the game server creates them '
                f'on its first start with this version): {e(ex)}</p>')
    presets = "".join(f'<option value="{e(k)}">{e(t)}</option>' for k, t in DUMMY_BUFF_PRESETS)
    r = rows[0] if rows else (0,) + (0,) * len(dummy_fields) + (None, None, None)
    vals, desc, updated, worn = r[1:1 + len(dummy_fields)], r[-3], r[-2], r[-1]
    kit_n = len([x for x in (worn or "").split(",") if x.strip()])
    fields = "".join(f'<label>{e(label)}<br><input name="{f}" value="{v}" size="6" inputmode="numeric"></label>'
                     for (f, _, label), v in zip(dummy_fields, vals))
    form = (f'<p class="muted">Every Target Drudge uses this one setup. Saving it updates every placed drudge right away '
            f'(and any you place later). Nothing about it can be changed in game.</p>'
            + (f'<p class="muted">Last saved {fmt_t(updated)} UTC.</p>' if updated else '')
            + f'<p class="wrapd">{e(desc or "(not set yet)")}</p>'
            + f'<p class="muted">{"Wearing a kit of " + str(kit_n) + " items: hits use the player armor rules (worn armor and underclothes with their Impenetrability and banes, hollow and imperil as in PvP), and the armor numbers below are not used." if kit_n else "No kit: the armor numbers below are its armor."}</p>'
            f'<form method="post" action="/dummy-set"><input type="hidden" name="guid" value="0">'
            f'<div class="filters">{fields}</div>'
            f'<p class="muted">The five ratings are the drudge\'s totals, as a character\'s own panel shows them. Nothing is added from the worn kit or from buffs. '
            f'Copying an online character fills them in with that character\'s totals (gear, augmentations, luminance and buffs counted), '
            f'and a defense they have specialized adds its damage resist rating against that kind of attack, as it does for them.</p>'
            f'<div class="filters"><label>Copy a character (blank = keep, none = no kit). Online: their worn kit, every buff active on them and on their armor, their defenses and their ratings, exactly as they are now. Offline: their worn kit only<br>'
            f'<input name="kit" size="28" placeholder="e.g. Silas Renner"></label>'
            f'<label>Buffs<br><select name="preset">{presets}</select></label>'
            f'<label>Extra buffs (spell names or ids, comma-separated)<br><input name="extra" size="40" placeholder="e.g. Incantation of Armor Self, 4407"></label></div>'
            f'<div class="filters"><input name="by" placeholder="Your name" size="12" aria-label="Your name"> <button>Save</button>'
            f'<span class="muted">To copy someone fully buffed: have them log in and buff, then save with their name while they are online.</span></div></form>')
    hist = "".join(f'<tr><td>{fmt_t(t)}</td><td>{e(b or "")}</td>'
                   f'<td class="{"yes" if st == "applied" else "no" if st == "rejected" else "muted"}">{e(st)}</td><td class="muted wrapd">{e(m or "")}</td></tr>'
                   for g, t, b, st, m in reqs if g == 0)
    return (f"<h2>Target Drudge setup</h2>{note}{form}"
            + '<h2>Recent setup changes</h2><div class="wrap"><table><thead><tr><th>When (UTC)</th><th>By</th><th>Status</th><th></th></tr></thead>'
            + f'<tbody>{hist or "<tr><td colspan=4 class=muted>None yet</td></tr>"}</tbody></table></div>')


def dummy_set(form):
    """Queues a change to the Target Drudge setup as a training_dummy_request row. Returns an error, or "" when sent.
    No password: the drudge setup only affects the test targets (the PvP damage settings still need the edit password)."""
    g = form.get("guid", [""])[0]
    if not g.isdigit():
        return "Bad dummy."
    req = {}
    for f, _, label in DUMMY_FIELDS:
        v = form.get(f, [""])[0].strip()
        if v == "":
            continue
        if not v.isdigit():
            return f"{label}: {v} is not a whole number. Nothing was changed."
        req[f] = int(v)
    preset = form.get("preset", ["keep"])[0]
    extra = form.get("extra", [""])[0].strip()
    if preset != "keep":
        req["buffs"] = ",".join(([] if preset == "none" else [preset]) + ([extra] if extra else []))
        req["buffs_mode"] = "replace"
    elif extra:
        req["buffs"], req["buffs_mode"] = extra, "add"
    worn = form.get("worn", ["keep"])[0]
    if worn in ("strip", "strip_under"):
        req["worn"] = worn
    if form.get("clean", [""])[0] == "1":
        req["clean"] = True
    kit = form.get("kit", [""])[0].strip()[:64]
    if kit:
        req["kit"] = kit
    by = (form.get("by", [""])[0].strip() or "admin page")[:64]
    conn = pymysql.connect(database="ace_shard", autocommit=True, **DB)
    try:
        with conn.cursor() as cur:
            targets = [0]   # one setup for every drudge
            ids = []
            for t in targets:
                cur.execute("INSERT INTO training_dummy_request (requested_At, requested_By, dummy_Guid, request) VALUES (UTC_TIMESTAMP(), %s, %s, %s)",
                            (by, t, json.dumps(req)))
                ids.append(cur.lastrowid)
            # wait (up to 10 seconds) for the game server to apply them, so the page that comes back shows the new values;
            # otherwise the form still shows the old ones, and saving it again puts them back
            marks = ",".join(["%s"] * len(ids))
            for _ in range(20):
                cur.execute(f"SELECT COUNT(*) FROM training_dummy_request WHERE id IN ({marks}) AND status = 'pending'", ids)
                if cur.fetchone()[0] == 0:
                    break
                time.sleep(0.5)
    finally:
        conn.close()
    print(f"[dummy] {by} queued a change for 0x{int(g):08X}: {json.dumps(req)}", flush=True)
    return ""


SOURCE_COLS = ["label", "kind", "skill", "weapon_type", "attack_type", "combat_style", "imbue", "damage_type", "damage", "variance", "damage_mod",
               "elemental_damage_mod", "speed", "offense", "crit_frequency", "crit_multiplier", "ignore_armor", "slayer", "slayer_bonus", "cast_on_strike",
               "workmanship", "tinkers", "wield_requirement", "spells", "buffs", "ammo_name", "ammo_damage", "ammo_damage_mod", "spell", "spell_level", "spell_shape",
               "caster_name", "caster_elemental_damage_mod", "caster_spells", "caster_buffs", "attacker_skill", "attacker_skill_current", "attacker_skill_base",
               "attacks", "hits", "misses", "crits", "damage_total", "min", "max", "avg"]
GROUP_KEYS = ("kind", "skill", "weapon_type", "attack_type", "imbue", "spell_shape")


def _sources(sj):
    try:
        rows = json.loads(sj or "[]")
        return rows if isinstance(rows, list) else []
    except ValueError:
        return []


def _source_table(rows):
    """One session's weapons and spells: what was used (with its stats) and how it did."""
    if not rows:
        return '<p class="muted">No weapon details (session from before weapon stats were recorded).</p>'
    out = []
    for r in rows:
        stats = ", ".join(f"{k.replace('_', ' ')} {r[k]}" for k in SOURCE_COLS[1:38] if k in r)
        hits, att = r.get("hits", 0), r.get("attacks", 0)
        out.append(f'<tr><td><b>{e(r.get("label"))}</b><br><span class="muted wrapd">{e(stats)}</span></td>'
                   f'<td class="n">{r.get("damage_total", 0):,}</td><td class="n">{hits}/{att}</td><td class="n">{r.get("avg", 0):,}</td>'
                   f'<td class="n">{r.get("min", 0):,}</td><td class="n">{r.get("max", 0):,}</td>'
                   f'<td class="n">{(100.0 * r.get("crits", 0) / hits) if hits else 0:.1f}%</td><td class="n">{(100.0 * r.get("misses", 0) / att) if att else 0:.1f}%</td></tr>')
    return ('<table><thead><tr><th>Weapon or spell, and its stats</th><th class="n">Damage</th><th class="n">Hits</th><th class="n">Avg</th><th class="n">Min</th><th class="n">Max</th>'
            '<th class="n">Crit</th><th class="n">Missed</th></tr></thead><tbody>' + "".join(out) + "</tbody></table>")


def balance_summary(all_sources):
    """Every session's weapons and spells grouped by kind, skill, weapon type, attack type, imbue and spell shape."""
    groups = {}
    for r in all_sources:
        key = tuple(r.get(k, "") or "" for k in GROUP_KEYS)
        g = groups.setdefault(key, {"sessions": set(), "attacks": 0, "hits": 0, "misses": 0, "crits": 0, "damage": 0, "min": None, "max": 0, "skill": []})
        g["sessions"].add(r["_session"])
        for k in ("attacks", "hits", "misses", "crits"):
            g[k] += r.get(k, 0) or 0
        g["damage"] += r.get("damage_total", 0) or 0
        if (r.get("hits") or 0) > 0:
            g["min"] = r.get("min", 0) if g["min"] is None else min(g["min"], r.get("min", 0))
            g["max"] = max(g["max"], r.get("max", 0) or 0)
        if r.get("attacker_skill_current"):
            g["skill"].append(r["attacker_skill_current"])
    out = []
    for key, g in sorted(groups.items(), key=lambda kv: (-kv[1]["hits"])):
        avg = g["damage"] / g["hits"] if g["hits"] else 0
        sk = sum(g["skill"]) / len(g["skill"]) if g["skill"] else 0
        out.append("<tr>" + "".join(f"<td>{e(v)}</td>" for v in key)
                   + f'<td class="n">{len(g["sessions"])}</td><td class="n">{g["hits"]:,}/{g["attacks"]:,}</td><td class="n"><b>{avg:,.1f}</b></td>'
                   + f'<td class="n">{g["min"] or 0:,}</td><td class="n">{g["max"]:,}</td>'
                   + f'<td class="n">{(100.0 * g["crits"] / g["hits"]) if g["hits"] else 0:.1f}%</td>'
                   + f'<td class="n">{(100.0 * g["misses"] / g["attacks"]) if g["attacks"] else 0:.1f}%</td><td class="n">{sk:,.0f}</td></tr>')
    if not out:
        return '<p class="muted">No weapon details recorded yet.</p>'
    return ('<div class="wrap"><table><thead><tr><th>Kind</th><th>Skill</th><th>Weapon type</th><th>Attack type</th><th>Imbue</th><th>Spell shape</th>'
            '<th class="n">Sessions</th><th class="n">Hits</th><th class="n">Avg hit</th><th class="n">Min</th><th class="n">Max</th><th class="n">Crit</th>'
            '<th class="n">Missed</th><th class="n">Avg skill</th></tr></thead><tbody>' + "".join(out) + "</tbody></table></div>")


def dummy_csv(name, days):
    """One row per weapon or spell per session, for a spreadsheet."""
    import csv
    import io
    args, where = [], []
    if name:
        where.append("character_Name = %s")
        args.append(name)
    if days:
        where.append("ended_At >= UTC_TIMESTAMP() - INTERVAL %s DAY")
        args.append(int(days))
    rows = shard_rows("SELECT id, ended_At, character_Name, character_Level, seconds, dps, dummy_Setup, settings, sources_json FROM training_dummy_session "
                      + (("WHERE " + " AND ".join(where)) if where else "") + " ORDER BY id", args)
    cat = {r["key"]: r for r in load_catalog()["settings"]}
    buf = io.StringIO()
    w = csv.writer(buf)
    w.writerow(["session", "ended_utc", "character", "character_level", "session_seconds", "session_dps"] + SOURCE_COLS + ["damage_types", "dummy_setup", "pvp_settings_changed"])
    for sid, ended, who, lvl, secs, dps, setup, settings, sj in rows:
        try:
            snap = json.loads(settings or "{}")
        except ValueError:
            snap = {}
        changed = "; ".join(f"{k}={norm(cat[k]['type'], v)}" for k, v in sorted(snap.items())
                            if k in cat and norm(cat[k]["type"], v) != norm(cat[k]["type"], cat[k]["default"]))
        for r in _sources(sj):
            vals = [r.get(c, "") for c in SOURCE_COLS]
            w.writerow([sid, fmt_t(ended), who, lvl, round(secs or 0, 1), round(dps or 0, 1)] + ["" if v is None else v for v in vals]
                       + [json.dumps(r.get("damage_types", {})), setup or "", changed])
    return buf.getvalue()


def dummy_page(name, sent="", bad=""):
    cat = {r["key"]: r for r in load_catalog()["settings"]}
    args, where = [], ""
    if name:
        where, args = "WHERE character_Name = %s", [name]
    try:
        rows = shard_rows("SELECT id, ended_At, character_Name, character_Level, seconds, attacks, hits, evaded, resisted, crits, damage, dps, "
                          f"dummy_Setup, sources, settings, sources_json FROM training_dummy_session {where} ORDER BY id DESC LIMIT 100", args)
        err = ""
    except Exception as ex:
        rows, err = [], f'<p class="err">Could not read training_dummy_session: {e(ex)}</p>'

    def pct(n, of):
        return f"{100.0 * n / of:.1f}%" if of else "-"

    out = []
    all_sources = []
    for (sid, ended, who, lvl, secs, attacks, hits, evaded, resisted, crits, dmg, dps, setup, sources, settings, sj) in rows:
        srcs = _sources(sj)
        for r in srcs:
            all_sources.append(dict(r, _session=sid))
        try:
            snap = json.loads(settings or "{}")
        except ValueError:
            snap = {}
        diff = []
        for k, v in sorted(snap.items()):
            r = cat.get(k)
            if r and norm(r["type"], v) != norm(r["type"], r["default"]):
                diff.append(f"{k} = {norm(r['type'], v)}")
        out.append(f'<tr><td class="n">{sid}</td><td>{fmt_t(ended)}</td>'
                   f'<td><a href="/dummy?name={quote(who or "")}">{e(who or "")}</a> <span class="muted">{lvl}</span></td>'
                   f'<td class="n">{secs:.0f}s</td><td class="n"><b>{dps:,.1f}</b></td><td class="n">{dmg:,}</td>'
                   f'<td class="n">{hits}/{attacks}</td><td class="n">{pct(crits, hits)}</td><td class="n">{pct(evaded, attacks)}</td><td class="n">{pct(resisted, attacks)}</td>'
                   f'<td class="wrapd"><details><summary>{e((setup or "")[:80])}...</summary><p>{e(setup or "")}</p>{_source_table(srcs) if srcs else "<pre>" + e(sources or "") + "</pre>"}'
                   f'<p><b>Settings changed from default ({len(diff)}):</b><br>{"<br>".join(e(d) for d in diff) or "none"}</p></details></td></tr>')
    note = (('<p class="yes">Sent. The game server applies it within about 5 seconds (see Recent dummy changes).</p>' if sent else "")
            + (f'<p class="err">{e(bad)}</p>' if bad else "")
            + ("" if EDIT_PASSWORD else '<p class="err">Editing is off: MONITOR_EDIT_PASSWORD is not set (see README.md).</p>'))
    csv_link = f'/dummy.csv{"?name=" + quote(name) if name else ""}'
    body = dummies_section(note) + f"""<h2>Balance summary</h2>
<p class="muted">Every weapon and spell from the sessions below (the last 100{', ' + e(name) + ' only' if name else ''}), grouped by kind, skill, weapon type, attack type,
imbue and spell shape. Avg hit is damage per landed hit; Missed is evaded or resisted. <a href="{csv_link}">Download every session as CSV</a> (one row per weapon or spell per
session, with all its stats, the dummy's setup and the PvP settings changed from default; add <code>?days=7</code> to limit it).</p>
{balance_summary(all_sources)}
<h2>Target Drudge sessions</h2>
<p class="muted">Each row is one attack session on a Target Drudge (it ends 15 seconds after the last hit). A player's hits on it use the PvP damage path, with the
dummy's armor, defenses, ratings and buffs (set in game with <code>/dummy</code>). Open a row for the per-weapon/spell breakdown and the PvP settings that were in effect.
Change settings on <a href="/pvp">PvP damage</a>, then attack again to compare.{' Showing ' + e(name) + ' only: <a href="/dummy">show everyone</a>.' if name else ''}</p>
{err}
<div class="wrap"><table><thead><tr><th class="n">#</th><th>Ended (UTC)</th><th>Character</th><th class="n">Time</th><th class="n">DPS</th><th class="n">Damage</th>
<th class="n">Hits</th><th class="n">Crit</th><th class="n">Evaded</th><th class="n">Resisted</th><th>Setup, breakdown and settings</th></tr></thead>
<tbody>{"".join(out) or '<tr><td colspan="11" class="muted">No sessions yet</td></tr>'}</tbody></table></div>"""
    return page("Target Drudge", body, refresh=False)


# ---------------------------------------------------------------- weapon tests (/weapontest in game)

WT_CATEGORIES = [("heavy", "Heavy Weapons"), ("light", "Light Weapons"), ("finesse", "Finesse Weapons"),
                 ("twohanded", "Two Handed Combat"), ("missile", "Missile Weapons")]
WT_VARIANTS = [("AR", "Armor Rending"), ("CS", "Critical Strike"), ("CB", "Crippling Blow"), ("Plain", "No imbue"), ("Hollow", "Hollow")]
WT_COLS = ("id, category, kind, variant, weapon_Name, wield, bar, attacks, strikes, hits, evaded, crits, damage, crit_Damage, min_Hit, max_Hit, "
           "seconds, evade_Chance, crit_Chance, attack_Skill, defense_Skill, info")
WT_SORT_JS = """<script>
document.querySelectorAll('table.sortable').forEach(function (t) {
  t.querySelectorAll('thead th').forEach(function (th, col) {
    th.style.cursor = 'pointer';
    th.title = 'Click to sort';
    th.addEventListener('click', function () {
      var body = t.tBodies[0], rows = Array.prototype.slice.call(body.rows);
      var down = th.dataset.dir !== 'down';
      t.querySelectorAll('thead th').forEach(function (o) { delete o.dataset.dir; });
      th.dataset.dir = down ? 'down' : 'up';
      function val(r) { var c = r.cells[col]; var v = c.dataset.v !== undefined ? c.dataset.v : c.textContent.trim(); var n = parseFloat(v); return isNaN(n) || c.dataset.t ? v.toLowerCase() : n; }
      rows.sort(function (a, b) { var x = val(a), y = val(b); if (typeof x !== typeof y) { x = String(x); y = String(y); } return (x < y ? -1 : x > y ? 1 : 0) * (down ? -1 : 1); });
      rows.forEach(function (r) { body.appendChild(r); });
    });
  });
});
</script>"""


def wt_rows(run_key):
    """One weapon test's rows as dicts, with the figures worked out from the counts."""
    out = []
    for r in shard_rows(f"SELECT {WT_COLS} FROM weapon_test_result WHERE run_Key = %s ORDER BY id", [run_key]):
        (rid, cat, kind, variant, name, wield, bar, attacks, strikes, hits, evaded, crits, damage, crit_damage, mn, mx,
         secs, evade_chance, crit_chance, attack_skill, defense_skill, info) = r
        try:
            info = json.loads(info or "{}")
        except ValueError:
            info = {}
        d = dict(id=rid, category=cat, kind=kind, variant=variant, weapon=name, wield=wield, bar=bar or 0, attacks=attacks, strikes=strikes, hits=hits,
                 evaded=evaded, crits=crits, damage=int(damage or 0), crit_damage=int(crit_damage or 0), min=mn, max=mx, seconds=secs or 0,
                 evade_chance=evade_chance or 0, crit_chance=crit_chance or 0, attack_skill=attack_skill, defense_skill=defense_skill, info=info)
        d["missile"] = cat == "missile"
        d["strikes_per_attack"] = strikes / attacks if attacks else 0
        d["hit_pct"] = 100.0 * hits / strikes if strikes else 0
        d["crit_pct"] = 100.0 * crits / hits if hits else 0
        d["avg_hit"] = d["damage"] / hits if hits else 0
        d["avg_crit"] = d["crit_damage"] / crits if crits else 0
        d["avg_normal"] = (d["damage"] - d["crit_damage"]) / (hits - crits) if hits > crits else 0
        d["per_attack"] = d["damage"] / attacks if attacks else 0
        d["attack_time"] = d["seconds"] / attacks if attacks else 0
        d["dps"] = d["damage"] / d["seconds"] if d["seconds"] else 0
        d["damage_type"] = ", ".join(k for k, _ in sorted((info.get("damage_types") or {}).items(), key=lambda kv: -kv[1])) or info.get("damage_type", "")
        out.append(d)
    return out


def wt_group_label(d):
    """Missile rows are compared within one accuracy, so each accuracy is its own group."""
    label = dict(WT_CATEGORIES).get(d["category"], d["category"])
    return f"{label}, {d['bar'] * 100:.0f}% accuracy" if d["missile"] else label


def wt_groups(rows):
    order = {c: i for i, (c, _) in enumerate(WT_CATEGORIES)}
    groups = {}
    for d in rows:
        groups.setdefault((order.get(d["category"], 99), d["bar"] if d["missile"] else 0, wt_group_label(d)), []).append(d)
    return [(k[2], v) for k, v in sorted(groups.items())]


def wt_summary(rows):
    """Average damage per second of every weapon kind, by skill and imbue."""
    variants = [v for v, _ in WT_VARIANTS if any(d["variant"] == v for d in rows)]
    head = "".join(f'<th class="n">{e(dict(WT_VARIANTS)[v])}</th>' for v in variants)
    body = []
    for label, group in wt_groups(rows):
        cells = []
        for v in variants:
            vals = [d["dps"] for d in group if d["variant"] == v and d["attacks"]]
            if not vals:
                cells.append('<td class="n muted">-</td>')
                continue
            avg = sum(vals) / len(vals)
            cells.append(f'<td class="n" data-v="{avg:.2f}"><b>{avg:,.1f}</b> <span class="muted">{min(vals):,.0f} to {max(vals):,.0f}</span></td>')
        body.append(f'<tr><td data-t="1">{e(label)}</td>{"".join(cells)}</tr>')
    return (f'<div class="wrap"><table class="sortable"><thead><tr><th>Skill</th>{head}</tr></thead><tbody>{"".join(body)}</tbody></table></div>')


def wt_table(group):
    best = max((d["dps"] for d in group), default=0) or 1
    missile = any(d["missile"] for d in group)
    out = []
    for d in sorted(group, key=lambda d: -d["dps"]):
        info = d["info"]
        skip = ("damage_types", "attack_types", "problem")
        stats = ", ".join(f"{k.replace('_', ' ')} {v}" for k, v in info.items() if k not in skip and not isinstance(v, (dict, list)))
        if info.get("attack_types"):
            stats += ". Swings: " + ", ".join(f"{k} {v}" for k, v in info["attack_types"].items())
        if info.get("damage_types"):
            stats += ". Hits by damage type: " + ", ".join(f"{k} {v}" for k, v in info["damage_types"].items())
        problem = f'<br><span class="err">Not tested: {e(info["problem"])}</span>' if info.get("problem") else ""
        variant = dict(WT_VARIANTS).get(d["variant"], d["variant"])
        share = 100.0 * d["dps"] / best
        out.append(
            f'<tr><td data-t="1"><b>{e(d["kind"])}</b>{problem}</td><td data-t="1">{e(variant)}</td><td class="n">{d["wield"]}</td>'
            + (f'<td data-t="1">{e(info.get("ammo_name", ""))}</td>' if missile else "")
            + f'<td data-t="1">{e(d["damage_type"])}</td>'
            f'<td class="n">{d["strikes_per_attack"]:.2f}</td>'
            f'<td class="n" data-v="{d["hit_pct"]:.3f}">{d["hit_pct"]:.1f}%</td>'
            f'<td class="n" data-v="{d["crit_pct"]:.3f}">{d["crit_pct"]:.1f}%</td>'
            f'<td class="n" data-v="{d["avg_hit"]:.2f}">{d["avg_hit"]:,.1f}</td>'
            f'<td class="n" data-v="{d["avg_normal"]:.2f}">{d["avg_normal"]:,.1f}</td>'
            f'<td class="n" data-v="{d["avg_crit"]:.2f}">{d["avg_crit"]:,.1f}</td>'
            f'<td class="n">{d["min"]:,}</td><td class="n">{d["max"]:,}</td>'
            f'<td class="n" data-v="{d["per_attack"]:.2f}">{d["per_attack"]:,.1f}</td>'
            f'<td class="n" data-v="{d["attack_time"]:.4f}">{d["attack_time"]:.2f}s</td>'
            f'<td class="n" data-v="{d["dps"]:.3f}"><b>{d["dps"]:,.1f}</b></td>'
            f'<td class="n" data-v="{share:.2f}">{share:.0f}%</td>'
            f'<td class="n">{d["attack_skill"]:,} / {d["defense_skill"]:,}</td>'
            f'<td class="n">{d["attacks"]:,} / {d["strikes"]:,} / {d["hits"]:,} / {d["crits"]:,}</td>'
            f'<td class="wrapd"><details><summary>{e(d["weapon"])}</summary><span class="muted">{e(stats)}</span></details></td></tr>')
    return ('<div class="wrap"><table class="sortable"><thead><tr><th>Weapon</th><th>Imbue</th><th class="n">Wield</th>'
            + ("<th>Ammunition</th>" if missile else "")
            + '<th>Damage type</th><th class="n">Strikes per attack</th><th class="n">Hit chance</th><th class="n">Crit rate</th>'
            '<th class="n">Avg hit</th><th class="n">Avg normal hit</th><th class="n">Avg crit</th><th class="n">Min</th><th class="n">Max</th>'
            '<th class="n">Damage per attack</th><th class="n">Attack time</th><th class="n">Damage per second</th><th class="n">Of the best</th>'
            '<th class="n">Attack / defense skill</th><th class="n">Attacks / strikes / hits / crits</th><th>Weapon and its stats</th></tr></thead>'
            f'<tbody>{"".join(out)}</tbody></table></div>')


def wt_runs(limit=30):
    return shard_rows("SELECT run_Key, started_At, seconds, character_Name, attacks_Per_Weapon, attack_Height, target_Position, target_Setup, attacker, settings "
                      "FROM weapon_test_run ORDER BY run_Key DESC LIMIT %s", [limit])


def weapons_csv(run_key):
    import csv
    import io
    runs = [r for r in wt_runs(500) if str(r[0]) == str(run_key)] if run_key else wt_runs(1)
    buf = io.StringIO()
    w = csv.writer(buf)
    cols = ["category", "kind", "variant", "weapon", "wield", "bar", "attacks", "strikes", "hits", "evaded", "crits", "damage", "crit_damage", "min", "max",
            "seconds", "strikes_per_attack", "hit_pct", "crit_pct", "avg_hit", "avg_normal", "avg_crit", "per_attack", "attack_time", "dps",
            "evade_chance", "crit_chance", "attack_skill", "defense_skill", "damage_type"]
    names = {"bar": "power_or_accuracy", "variant": "imbue", "dps": "damage_per_second", "per_attack": "damage_per_attack", "attack_time": "seconds_per_attack"}
    w.writerow(["run", "started_utc", "character", "attack_height", "position"] + [names.get(c, c) for c in cols] + ["weapon_stats", "target_setup"])
    for run in runs:
        key, started, _, who, _, height, position, setup = run[:8]
        for d in wt_rows(key):
            vals = [round(d[c], 4) if isinstance(d[c], float) else d[c] for c in cols]
            w.writerow([key, fmt_t(started), who, height, position] + vals + [json.dumps(d["info"]), setup or ""])
    return buf.getvalue()


def weapons_page(run_key):
    try:
        runs = wt_runs()
    except Exception as ex:
        return page("Weapon tests", f'<h2>Weapon tests</h2><p class="muted">No weapon test has been saved yet. In game, as an admin, stand in front of a '
                    f'Target Drudge with empty hands and type <code>/weapontest</code>.</p><p class="muted">({e(ex)})</p>', refresh=False)
    if not runs:
        return page("Weapon tests", '<h2>Weapon tests</h2><p class="muted">No weapon test has been saved yet. In game, as an admin, stand in front of a '
                    'Target Drudge with empty hands and type <code>/weapontest</code>.</p>', refresh=False)
    run = next((r for r in runs if str(r[0]) == str(run_key)), runs[0])
    key, started, secs, who, attacks, height, position, setup, attacker, settings = run
    rows = wt_rows(key)

    picker = " ".join((f'<b>{fmt_t(r[1])}</b>' if r[0] == key else f'<a href="/weapons?run={r[0]}">{fmt_t(r[1])}</a>') + f' <span class="muted">{e(r[3])}</span>,'
                      for r in runs).rstrip(",")

    cat = {r["key"]: r for r in load_catalog()["settings"]}
    try:
        snap = json.loads(settings or "{}")
    except ValueError:
        snap = {}
    diff = [f"{k} = {norm(cat[k]['type'], v)}" for k, v in sorted(snap.items())
            if k in cat and norm(cat[k]["type"], v) != norm(cat[k]["type"], cat[k]["default"])]
    try:
        att = json.loads(attacker or "{}")
    except ValueError:
        att = {}
    att_text = ", ".join(f"{k.replace('_', ' ')} {v}" for k, v in att.items() if k != "buffs")

    tested = [d for d in rows if d["attacks"]]
    tables = "".join(f"<h2>{e(label)}</h2>{wt_table(group)}" for label, group in wt_groups(rows))
    body = f"""<h2>Weapon tests</h2>
<p class="muted">Each test is one <code>/weapontest</code> in game: every high end weapon run against a Target Drudge by the server's own hit calculation,
without anyone swinging. Nothing here comes from real swings; the Target Drudge page has those. Tests: {picker}</p>
<p><b>{fmt_t(started)} UTC</b> by {e(who)}: {len(tested)} rows, {attacks:,} attacks each, attack height {e(height)}, standing {e(position)}, took {secs:.0f} seconds.
<a href="/weapons.csv?run={key}">Download as CSV</a></p>
<details><summary>The Target Drudge it was run against</summary><p class="wrapd">{e(setup or "")}</p></details>
<details><summary>The attacker</summary><p class="wrapd">{e(att_text)}</p><p class="wrapd muted">Buffs: {e(att.get("buffs", "") or "none")}</p></details>
<details><summary>PvP settings changed from default at the time ({len(diff)})</summary><p>{"<br>".join(e(x) for x in diff) or "none"}</p></details>
<h2>Damage per second by skill and imbue</h2>
<p class="muted">The average over every weapon kind of that skill, with the lowest and highest kind beside it. Melee is at a full power bar.
Change settings on <a href="/pvp">PvP damage</a>, run <code>/weapontest</code> again, and compare the two tests.</p>
{wt_summary(tested)}
<p class="muted">In the tables below, click a column heading to sort. <b>Strikes per attack</b> is how many times one attack hits (multi-strike weapons and
two handed weapons strike more than once). <b>Hit chance</b> is strikes that were not evaded. <b>Attack time</b> is the swing at the attacker's speed plus the
power bar refill for melee, and aim, reload and the accuracy bar refill for missile, as the server times them; a real fight adds lag and movement.
<b>Of the best</b> compares damage per second with the best weapon in the same table.</p>
{tables}{WT_SORT_JS}"""
    return page("Weapon tests", body, refresh=False)


class Handler(BaseHTTPRequestHandler):
    def do_POST(self):
        url = urlparse(self.path)
        try:
            origin = self.headers.get("Origin")
            if url.path not in ("/wiki-contributor", "/pvp-set", "/dummy-set", "/sign-out") or (origin and urlparse(origin).netloc != self.headers.get("Host", "")):
                self.send_error(403)
                return
            n = min(int(self.headers.get("Content-Length") or 0), 200000 if url.path == "/pvp-set" else 8000)
            form = parse_qs(self.rfile.read(n).decode("utf-8", "replace"))
            if url.path == "/dummy-set":
                bad = dummy_set(form)
                self.send_response(303)
                self.send_header("Location", "/dummy?" + (f"bad={quote(bad)}" if bad else "sent=1"))
                self.send_header("Content-Length", "0")
                self.end_headers()
                return
            if url.path == "/sign-out":
                self.send_response(303)
                self.send_header("Location", "/pvp")
                self.send_header("Set-Cookie", pass_cookie("", 0))
                self.send_header("Content-Length", "0")
                self.end_headers()
                return
            if url.path == "/pvp-set":
                user = read_pass(self.headers.get("Cookie"))
                allowed_in = user is not None or password_ok(form)
                sent, bad = pvp_set(form, user)
                self.send_response(303)
                self.send_header("Location", f"/pvp?sent={sent}" + (f"&bad={quote(bad)}" if bad else ""))
                if allowed_in:
                    # sign this browser in (or renew its pass), remembering the name it used
                    self.send_header("Set-Cookie", pass_cookie(make_pass(form.get("by", [""])[0].strip() or user)))
                self.send_header("Content-Length", "0")
                self.end_headers()
                return
            cid = form.get("id", [""])[0]
            if cid.isdigit():
                set_contributor(int(cid), form.get("on", [""])[0] == "1")
            back = self.headers.get("Referer") or "/levels"
            back = urlparse(back)
            self.send_response(303)
            self.send_header("Location", (back.path or "/levels") + (f"?{back.query}" if back.query else ""))
            self.send_header("Content-Length", "0")
            self.end_headers()
        except Exception:
            traceback.print_exc()
            self.send_error(500)

    def do_GET(self):
        url = urlparse(self.path)
        q = parse_qs(url.query)
        try:
            if url.path == "/":
                body = overview(q.get("sort", [""])[0])
            elif url.path == "/find":
                body = find_page(q.get("q", [""])[0])
            elif url.path == "/account":
                body = account_page(q.get("name", [""])[0])
            elif url.path == "/levels":
                body = levels_page(q.get("sort", [""])[0], q.get("hours", [""])[0])
            elif url.path == "/allegiances":
                body = allegiances_page()
            elif url.path == "/top":
                body = top_page()
            elif url.path == "/bank":
                body = bank_page()
            elif url.path == "/ips":
                body = ips_page()
            elif url.path == "/ip":
                body = ip_page(q.get("addr", [""])[0])
            elif url.path == "/casting":
                body = casting_page()
            elif url.path == "/settings":
                body = settings_page()
            elif url.path == "/pvp":
                body = pvp_page(q.get("sent", [""])[0] if q.get("sent", ["0"])[0] != "0" else "", q.get("bad", [""])[0], read_pass(self.headers.get("Cookie")))
            elif url.path == "/dummy.csv":
                d = q.get("days", [""])[0]
                data = dummy_csv(q.get("name", [""])[0], d if d.isdigit() else "").encode("utf-8")
                self.send_response(200)
                self.send_header("Content-Type", "text/csv; charset=utf-8")
                self.send_header("Content-Disposition", 'attachment; filename="target-drudge-sessions.csv"')
                self.send_header("Content-Length", str(len(data)))
                self.end_headers()
                self.wfile.write(data)
                return
            elif url.path == "/weapons.csv":
                data = weapons_csv(q.get("run", [""])[0]).encode("utf-8")
                self.send_response(200)
                self.send_header("Content-Type", "text/csv; charset=utf-8")
                self.send_header("Content-Disposition", 'attachment; filename="weapon-test.csv"')
                self.send_header("Content-Length", str(len(data)))
                self.end_headers()
                self.wfile.write(data)
                return
            elif url.path == "/weapons":
                body = weapons_page(q.get("run", [""])[0])
            elif url.path == "/dummy":
                body = dummy_page(q.get("name", [""])[0], q.get("sent", [""])[0], q.get("bad", [""])[0])
                who = read_pass(self.headers.get("Cookie"))
                if who:     # a signed-in browser has its name filled in on the Target Drudge form too
                    body = body.replace('<input name="by" placeholder="Your name" size="12" aria-label="Your name">',
                                        f'<input name="by" placeholder="Your name" size="12" aria-label="Your name" value="{e(who)}">')
            elif url.path == "/health":
                body = "ok"
            else:
                self.send_error(404)
                return
            data = body.encode("utf-8")
            self.send_response(200)
            self.send_header("Content-Type", "text/html; charset=utf-8" if body != "ok" else "text/plain")
            self.send_header("Content-Length", str(len(data)))
            self.end_headers()
            self.wfile.write(data)
        except Exception:
            traceback.print_exc()
            self.send_error(500)

    def log_message(self, fmt, *args):
        pass


if __name__ == "__main__":
    threading.Thread(target=collector, daemon=True).start()
    print(f"JawnTide monitor on port {PORT}, snapshot every {INTERVAL}s, plus every vendor alternate currency", flush=True)
    ThreadingHTTPServer(("0.0.0.0", PORT), Handler).serve_forever()
