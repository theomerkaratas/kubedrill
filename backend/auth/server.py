"""Auth backend: accounts and sessions in PostgreSQL.

  POST /api/auth/signup   {email, password} -> creates the account and signs in
  POST /api/auth/signin   {email, password} -> sets the session cookie
  POST /api/auth/signout                    -> ends the session
  GET  /api/auth/me                         -> the signed-in user, or 401
  GET  /api/auth/verify                     -> 204 or 401, used by nginx's auth_request
"""
import asyncio
import hashlib
import hmac
import os
import re
import secrets

import asyncpg
from aiohttp import web

COOKIE = "kubedrill_session"
SESSION_DAYS = 30
MIN_PASSWORD, MAX_PASSWORD = 8, 256
EMAIL = re.compile(r"^[^@\s]+@[^@\s]+$")

SCHEMA = """
CREATE TABLE IF NOT EXISTS users (
  id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  email         text        NOT NULL UNIQUE,
  password_hash text        NOT NULL,
  created_at    timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS sessions (
  token_hash bytea       PRIMARY KEY,
  user_id    bigint      NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  expires_at timestamptz NOT NULL
);
"""

# scrypt with the parameters recommended by OWASP (16 MiB per hash)
SCRYPT = {"n": 2**14, "r": 8, "p": 5, "dklen": 32}
hashing = asyncio.Semaphore(4)


def hash_sync(password, salt):
    return hashlib.scrypt(password.encode(), salt=salt, maxmem=64 * 1024 * 1024, **SCRYPT)


async def scrypt(password, salt):
    async with hashing:
        return await asyncio.to_thread(hash_sync, password, salt)


async def hash_password(password):
    salt = secrets.token_bytes(16)
    return f"{salt.hex()}${(await scrypt(password, salt)).hex()}"


async def password_matches(password, stored):
    salt, digest = stored.split("$")
    return hmac.compare_digest(await scrypt(password, bytes.fromhex(salt)), bytes.fromhex(digest))


def token_hash(token):
    return hashlib.sha256(token.encode()).digest()


def error(status, message):
    return web.json_response({"error": message}, status=status)


async def credentials(request):
    try:
        body = await request.json()
        email, password = body["email"].strip().lower(), body["password"]
    except (ValueError, KeyError, TypeError, AttributeError):
        return None
    if not isinstance(password, str) or len(password) > MAX_PASSWORD or len(email) > 254:
        return None
    return email, password


async def start_session(db, user_id, email, status=200):
    token = secrets.token_urlsafe(32)
    await db.execute("DELETE FROM sessions WHERE expires_at <= now()")
    await db.execute(
        "INSERT INTO sessions VALUES ($1, $2, now() + make_interval(days => $3))",
        token_hash(token), user_id, SESSION_DAYS)
    response = web.json_response({"id": user_id, "email": email}, status=status)
    response.set_cookie(COOKIE, token, max_age=SESSION_DAYS * 86400, path="/",
                        httponly=True, samesite="Strict")
    return response


async def current_user(request):
    token = request.cookies.get(COOKIE)
    if not token:
        return None
    return await request.app["db"].fetchrow(
        """SELECT u.id, u.email FROM sessions s JOIN users u ON u.id = s.user_id
           WHERE s.token_hash = $1 AND s.expires_at > now()""", token_hash(token))


async def signup(request):
    creds = await credentials(request)
    if not creds or not EMAIL.match(creds[0]):
        return error(400, "Enter a valid email address and a password.")
    email, password = creds
    if len(password) < MIN_PASSWORD:
        return error(400, f"The password needs at least {MIN_PASSWORD} characters.")
    db = request.app["db"]
    try:
        user_id = await db.fetchval(
            "INSERT INTO users (email, password_hash) VALUES ($1, $2) RETURNING id",
            email, await hash_password(password))
    except asyncpg.UniqueViolationError:
        return error(409, "An account with this email already exists.")
    return await start_session(db, user_id, email, status=201)


async def signin(request):
    creds = await credentials(request)
    if not creds:
        return error(400, "Enter your email address and password.")
    email, password = creds
    db = request.app["db"]
    user = await db.fetchrow("SELECT id, password_hash FROM users WHERE email = $1", email)
    # Hash even for unknown emails, so the response time doesn't reveal which accounts exist.
    ok = await password_matches(password, user["password_hash"] if user else request.app["dummy"])
    if not user or not ok:
        return error(401, "Wrong email or password.")
    return await start_session(db, user["id"], email)


async def signout(request):
    token = request.cookies.get(COOKIE)
    if token:
        await request.app["db"].execute("DELETE FROM sessions WHERE token_hash = $1", token_hash(token))
    response = web.Response(status=204)
    response.del_cookie(COOKIE, path="/")
    return response


async def me(request):
    user = await current_user(request)
    if not user:
        return error(401, "Not signed in.")
    return web.json_response(dict(user), headers={"Cache-Control": "no-store"})


async def verify(request):
    return web.Response(status=204 if await current_user(request) else 401)


async def database(app):
    for attempt in range(60):
        try:
            pool = await asyncpg.create_pool(os.environ["DATABASE_URL"], min_size=1, max_size=10)
            break
        except (OSError, asyncpg.PostgresError):
            if attempt == 59:
                raise
            await asyncio.sleep(1)
    await pool.execute(SCHEMA)
    app["db"] = pool
    app["dummy"] = await hash_password(secrets.token_hex(16))
    yield
    await pool.close()


app = web.Application(client_max_size=16 * 1024)
app.cleanup_ctx.append(database)
app.add_routes([
    web.post("/api/auth/signup", signup),
    web.post("/api/auth/signin", signin),
    web.post("/api/auth/signout", signout),
    web.get("/api/auth/me", me),
    web.get("/api/auth/verify", verify),
])
web.run_app(app, port=8000, print=None)
