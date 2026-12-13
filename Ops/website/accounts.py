"""
JawnTide My accounts (/accounts): one website login for every game account a player owns.

A login starts with one game account (the one registered on /wiki/link). Here a signed-in player adds their other accounts
the same way that one was proven: the site shows a code, the player types /wiki CODE in game with a character on the
other account, and the account is added to the login. If that account already had a login of its own, the two logins
are merged into the one the player is signed in with (the other login's name and password stop working; its wiki edits
and its accounts move over).

With more than one account the player picks which one the Market and the Suit Builder work on (remembered in the
browser), and the Suit Builder's Item search can look through every account at once. The page also lists each account's
characters and bank balances.

Storage: ace_wiki.user_account (wiki-schema.sql). Reads ace_shard.character and ace_shard.account_bank (market-setup.sh).
"""
import re
import secrets
import traceback
from datetime import datetime, timedelta
from urllib.parse import parse_qs, urlparse

import market
import wiki

e = wiki.e
MAX_ACCOUNTS = 30
BANK = [("pyreals", "Pyreals"), ("pk_trophies", "PK Trophies"), ("luminance", "Luminance"), ("key_darkbeat", "Darkbeat keys"),
        ("key_hera", "Hera keys"), ("key_skeleton", "Skeleton keys")]
CSS = """
.acct{background:var(--panel);border:1px solid var(--line);border-radius:6px;padding:.8rem 1rem;margin:.8rem 0;max-width:52rem}
.acct h2{font-size:1.15rem;margin:.1rem 0 .4rem}
.acct .tag{font-size:.8rem;color:var(--gold);border:1px solid var(--line);border-radius:3px;padding:.05rem .4rem;margin-left:.5rem}
.acct p{margin:.3rem 0}
.acct form{display:inline}
.acct .row{margin-top:.6rem}
"""


def _page(h, title, body, user, status=200):
    market._page(h, title, f"<style>{CSS}</style>" + body, user, status=status, nav="/accounts")


def _redirect(h, where, cookie=None):
    headers = {"Location": where}
    if cookie:
        secure = "; Secure" if h.headers.get("X-Forwarded-Proto") == "https" else ""
        headers["Set-Cookie"] = cookie + "; HttpOnly; SameSite=Lax" + secure
    wiki._send(h, 303, "", "text/plain", headers)


def _same_browser(h, code):
    for part in h.headers.get("Cookie", "").split(";"):
        k, _, v = part.strip().partition("=")
        if k == "jtadd" and secrets.compare_digest(v, code):
            return True
    return False


def _ready():
    """False until wiki-setup.sh has made ace_wiki.user_account."""
    try:
        wiki._q("SELECT 1 FROM user_account LIMIT 1")
        return True
    except Exception:
        return False


def _characters(ids):
    out = {i: [] for i in ids}
    try:
        marks = ",".join(["%s"] * len(ids))
        for acc, name, level in market._q(
                "SELECT c.account_Id, c.name, COALESCE(l.value, 1) FROM `character` c LEFT JOIN biota_properties_int l ON l.object_Id = c.id AND l.type = 25 "
                f"WHERE c.account_Id IN ({marks}) AND NOT {market.gone_sql()} ORDER BY c.name", tuple(ids)):
            out[int(acc)].append((name, int(level)))
    except Exception:
        pass
    return out


def _bank(ids):
    """{account: {currency: amount}}; empty until market-setup.sh has let the website read ace_shard.account_bank."""
    out = {i: {} for i in ids}
    try:
        marks = ",".join(["%s"] * len(ids))
        for acc, cur, amount in market._q(f"SELECT account_Id, currency, amount FROM account_bank WHERE account_Id IN ({marks})", tuple(ids)):
            out[int(acc)][cur] = int(amount)
    except Exception:
        return None
    return out


def page(h, user, query):
    if not user:
        return wiki._redirect(h, "/wiki/login?next=/accounts")
    msg = (query.get("msg", [""])[0] or "")[:300]
    accounts = user["accounts"]
    ids = [a["id"] for a in accounts]
    chars, bank = _characters(ids), _bank(ids)
    cards = []
    for a in accounts:
        using = a["id"] == user["account"]
        names = ", ".join(f"{e(n)} ({lv})" for n, lv in chars.get(a["id"], [])) or "<span class=muted>no characters</span>"
        money = ""
        if bank is not None:
            have = [f"{label}: <b>{bank[a['id']].get(code, 0):,}</b>" for code, label in BANK if bank[a["id"]].get(code)]
            money = f'<p>Bank: {" &middot; ".join(have) if have else "<span class=muted>empty</span>"}</p>'
        buttons = ""
        if len(accounts) > 1:
            buttons += ('<span class="muted">The Market and the Suit Builder are using this account.</span> ' if using else
                        f'<form method="post" action="/accounts/use">{wiki._hidden(user)}<input type="hidden" name="account" value="{a["id"]}">'
                        f'<button class="btn">Use for the Market and Suit Builder</button></form> ')
        if not a["first"]:
            buttons += (f'<form method="post" action="/accounts/remove" onsubmit="return confirm(\'Remove this account from your login?\')">{wiki._hidden(user)}'
                        f'<input type="hidden" name="account" value="{a["id"]}"><button class="link">Remove</button></form>')
        cards.append(f'<div class="acct"><h2>{e(a["label"])}\'s account'
                     f'{"<span class=tag>you sign in with this one</span>" if a["first"] else ""}{"<span class=tag>in use</span>" if using and len(accounts) > 1 else ""}</h2>'
                     f'<p>Characters: {names}</p>{money}<div class="row">{buttons}</div></div>')
    add = ('<form method="post" action="/accounts/add">' + wiki._hidden(user) + '<button class="btn">Add another account</button></form>'
           if _ready() else '<p class="muted">Adding accounts isn\'t switched on yet.</p>')
    body = (f'<h1>My accounts</h1><p class="lede">One login for all of your game accounts. Add each account by typing a code in game with one of its '
            f'characters. Then <a href="/suit?items=1">search every character, mule and house chest on all of them from one page</a>, '
            f'and pick which account the Market and the Suit Builder work on.</p>'
            f'{f"<p class=err>{e(msg)}</p>" if msg else ""}{"".join(cards)}'
            f'<p><a class="btn" href="/suit?items=1">Search all my items</a></p>'
            f'<h2>Add an account</h2><p>Only add accounts that are yours: every account on a login can reset that login\'s password. '
            f'If the account already has a login of its own, that login is merged into this one.</p>{add}'
            f'<p class="muted">In game, <code>/find NAME</code> searches the same places on every account on your login.</p>')
    _page(h, "My accounts", body, user)


def use(h, user):
    f = wiki._form(h)
    if not user or not wiki._csrf_ok(h, f, user):
        return _page(h, "Expired", "<h1>That form expired</h1>", user, 400)
    pick = f.get("account", "")
    if not pick.isdigit() or not any(a["id"] == int(pick) for a in user["accounts"]):
        return _redirect(h, "/accounts")
    _redirect(h, "/accounts", cookie=f"jta={int(pick)}; Path=/; Max-Age={wiki.SESSION_DAYS * 86400}")


def remove(h, user):
    f = wiki._form(h)
    if not user or not wiki._csrf_ok(h, f, user):
        return _page(h, "Expired", "<h1>That form expired</h1>", user, 400)
    pick = f.get("account", "")
    if pick.isdigit() and any(a["id"] == int(pick) and not a["first"] for a in user["accounts"]):
        wiki._x("DELETE FROM user_account WHERE account_id = %s AND user_id = %s", (int(pick), user["id"]))
    _redirect(h, "/accounts")


def add_start(h, user):
    f = wiki._form(h)
    if not user or not wiki._csrf_ok(h, f, user):
        return _page(h, "Expired", "<h1>That form expired</h1>", user, 400)
    if user["blocked"]:
        return _page(h, "Not allowed", "<h1>This login is blocked</h1>", user, 403)
    if len(user["accounts"]) >= MAX_ACCOUNTS:
        return _redirect(h, "/accounts?msg=" + wiki.quote(f"A login can hold {MAX_ACCOUNTS} accounts."))
    if wiki._limited("code:" + wiki._client_ip(h), 6, 600):
        return _page(h, "Slow down", "<h1>Too many codes</h1><p>Wait a few minutes before asking for another code.</p>", user, 429)
    code = "".join(secrets.choice(wiki.CODE_ALPHABET) for _ in range(8))
    wiki._x("INSERT INTO link_code (code, expires_at) VALUES (%s, %s)", (code, datetime.utcnow() + timedelta(minutes=wiki.CODE_MINUTES)))
    # the code only finishes in the browser that asked for it
    _redirect(h, f"/accounts/add?code={code}", cookie=f"jtadd={code}; Path=/accounts; Max-Age={(wiki.CODE_MINUTES + 30) * 60}")


def _code_row(h, code):
    """The confirmed link code's (account, character id, character name, access level), or a reason it can't be used."""
    row = wiki._q("SELECT expires_at, account_id, char_id, char_name, access_level, confirmed_at, used_at FROM link_code WHERE code = %s", (code,), one=True)
    if not row or row[6] or (not row[5] and row[0] < datetime.utcnow()) or (row[5] and row[5] < datetime.utcnow() - timedelta(minutes=30)):
        return None, "expired"
    if not _same_browser(h, code):
        return None, "browser"
    if not row[5]:
        return row, "waiting"
    return row, "ok"


def add_page(h, user, query):
    if not user:
        return wiki._redirect(h, "/wiki/login?next=/accounts")
    code = re.sub(r"[^A-Z0-9]", "", (query.get("code", [""])[0] or "").upper())[:8]
    row, state = _code_row(h, code) if code else (None, "expired")
    if state == "expired":
        return _page(h, "Code expired", '<h1>That code expired</h1><p><a href="/accounts">Back to My accounts</a> to get a new one.</p>', user, 410)
    if state == "browser":
        return _page(h, "Wrong browser", '<h1>Finish in the browser that made the code</h1><p>Or <a href="/accounts">get a new code</a> here.</p>', user, 403)
    if state == "waiting":
        mins = max(1, int((row[0] - datetime.utcnow()).total_seconds() // 60))
        return _page(h, "Type the code in game",
                     f'<h1>Type this in game</h1><div class="codebox linkcode">/wiki {code}</div>'
                     f'<p class="lede">Log in to JawnTide with a character on the account you want to add and type the line above in chat. '
                     f'The code works for about {mins} more minute{"s" if mins != 1 else ""}. This page checks automatically.</p>'
                     f'<p class="muted">Waiting for the game server…</p><meta http-equiv="refresh" content="4">', user)
    account, char_name = int(row[1]), row[3]
    if any(a["id"] == account for a in user["accounts"]):
        return _page(h, "Already added", f'<h1>{e(char_name)}\'s account is already on your login</h1>'
                                         f'<p>That character is on an account you already hold. Log in with a character on a different account and '
                                         f'<a href="/accounts">get a new code</a>.</p>', user)
    owner = wiki._owner_of(account)
    form = (f'<form method="post" action="/accounts/add/finish">{wiki._hidden(user)}<input type="hidden" name="code" value="{code}">'
            f'<div class="row"><button class="btn">{"Merge into my login" if owner else "Add this account"}</button> <a href="/accounts">Cancel</a></div></form>')
    if owner:
        return _page(h, "Merge logins",
                     f'<h1>{e(char_name)}\'s account already has a login</h1>'
                     f'<p class="lede">That account signs in to the site as <b>{e(owner[1])}</b>. Merging moves it, and any other accounts on that login, '
                     f'onto the login you\'re signed in with now (<b>{e(user["name"])}</b>). After that <b>{e(owner[1])}</b> can no longer sign in: '
                     f'you sign in as <b>{e(user["name"])}</b> for everything. Its wiki edits are kept under your name, and Market listings stay with their accounts.</p>{form}', user)
    _page(h, "Add account", f'<h1>Add {e(char_name)}\'s account?</h1><p class="lede">The game server confirmed the code. '
                            f'Add this account to the login <b>{e(user["name"])}</b>.</p>{form}', user)


def _merge(into, other):
    """Moves everything a login holds onto another login and deletes it. Returns the reason it can't be done, or None."""
    row = wiki._q("SELECT account_id, char_id, name, is_admin, blocked FROM wiki_user WHERE id = %s", (other,), one=True)
    if not row:
        return None
    if row[4]:
        return "That account's login is blocked, so it can't be merged. Ask staff."
    wiki._x("INSERT IGNORE INTO user_account (account_id, user_id, char_id, char_name) VALUES (%s, %s, %s, %s)", (row[0], other, row[1], row[2]))
    wiki._x("UPDATE user_account SET user_id = %s WHERE user_id = %s", (into, other))
    wiki._x("UPDATE revision SET user_id = %s WHERE user_id = %s", (into, other))
    if row[3]:
        wiki._x("UPDATE wiki_user SET is_admin = 1 WHERE id = %s", (into,))
    wiki._x("DELETE FROM session WHERE user_id = %s", (other,))
    wiki._x("DELETE FROM wiki_user WHERE id = %s", (other,))
    return None


def add_finish(h, user):
    f = wiki._form(h)
    if not user or not wiki._csrf_ok(h, f, user):
        return _page(h, "Expired", "<h1>That form expired</h1>", user, 400)
    code = re.sub(r"[^A-Z0-9]", "", f.get("code", "").upper())[:8]
    row, state = _code_row(h, code) if code else (None, "expired")
    if state != "ok" or user["blocked"]:
        return _page(h, "Code expired", '<h1>That code expired</h1><p><a href="/accounts">Start again</a>.</p>', user, 410)
    account, char_id, char_name, access = int(row[1]), int(row[2]), row[3], int(row[4] or 0)
    wiki._x("UPDATE link_code SET used_at = UTC_TIMESTAMP() WHERE code = %s AND used_at IS NULL", (code,))
    if any(a["id"] == account for a in user["accounts"]):
        return _redirect(h, "/accounts")
    owner = wiki._owner_of(account)
    if owner and int(owner[0]) != int(user["id"]):
        why = _merge(user["id"], int(owner[0]))
        if why:
            return _redirect(h, "/accounts?msg=" + wiki.quote(why))
    else:
        if len(user["accounts"]) >= MAX_ACCOUNTS:
            return _redirect(h, "/accounts?msg=" + wiki.quote(f"A login can hold {MAX_ACCOUNTS} accounts."))
        wiki._x("INSERT IGNORE INTO user_account (account_id, user_id, char_id, char_name) VALUES (%s, %s, %s, %s)",
                (account, user["id"], char_id, char_name))
    if access > 0:
        wiki._x("UPDATE wiki_user SET is_admin = 1 WHERE id = %s", (user["id"],))
    _redirect(h, "/accounts")


def handle(h, method):
    """Serves /accounts and the pages under it. Returns True when it handled the request."""
    url = urlparse(h.path)
    path = url.path.rstrip("/") or "/"
    if path != "/accounts" and not path.startswith("/accounts/"):
        return False
    query = parse_qs(url.query)
    try:
        user = wiki._current_user(h)
        if method == "POST" and h.headers.get("Origin") and urlparse(h.headers["Origin"]).netloc != h.headers.get("Host", ""):
            _page(h, "Not allowed", "<h1>That request came from another site</h1>", user, 403)
        elif path == "/accounts" and method == "GET":
            page(h, user, query)
        elif path == "/accounts/use" and method == "POST":
            use(h, user)
        elif path == "/accounts/remove" and method == "POST":
            remove(h, user)
        elif path == "/accounts/add" and method == "POST":
            add_start(h, user)
        elif path == "/accounts/add" and method == "GET":
            add_page(h, user, query)
        elif path == "/accounts/add/finish" and method == "POST":
            add_finish(h, user)
        else:
            _page(h, "Not found", "<h1>Not found</h1>", user, 404)
    except Exception:
        traceback.print_exc()
        try:
            wiki._send(h, 503, "<h1>My accounts is unavailable</h1><p>Try again in a minute.</p>")
        except Exception:
            pass
    return True
