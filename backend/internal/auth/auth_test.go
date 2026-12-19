package auth

import (
	"context"
	"fmt"
	"net/http"
	"net/http/httptest"
	"os"
	"strings"
	"testing"
	"time"

	"github.com/jackc/pgx/v5/pgxpool"
)

// Hashes made by the Python service (hashlib.scrypt, n=2**14 r=8 p=5): existing accounts must keep working.
var pythonHashes = []struct{ password, stored string }{
	{"correct horse battery staple", "000102030405060708090a0b0c0d0e0f$0fb95226d24318b2d572bc4bedd5a39284716ecfa932f71560827e81bbb296d9"},
	{"pässwörd-日本語-🔑", "00ff00ff00ff00ff00ff00ff00ff00ff$9f1be68c857aefa0231923db006eb05111ea34be80cad453931fe29c6f2a13e4"},
}

func TestVerifiesPythonHashes(t *testing.T) {
	for _, h := range pythonHashes {
		ok, err := passwordMatches(h.password, h.stored)
		if err != nil || !ok {
			t.Errorf("%q: ok=%v err=%v", h.password, ok, err)
		}
		if ok, _ := passwordMatches(h.password+"x", h.stored); ok {
			t.Errorf("%q: a wrong password matched", h.password)
		}
	}
}

func TestHashFormat(t *testing.T) {
	stored, err := hashPassword("hunter2hunter2")
	if err != nil {
		t.Fatal(err)
	}
	salt, digest, ok := strings.Cut(stored, "$")
	if !ok || len(salt) != 32 || len(digest) != 64 {
		t.Fatalf("format is <32 hex>$<64 hex>, got %q", stored)
	}
	if ok, err := passwordMatches("hunter2hunter2", stored); err != nil || !ok {
		t.Fatalf("round trip: ok=%v err=%v", ok, err)
	}
}

func TestMalformedStoredHash(t *testing.T) {
	for _, stored := range []string{"", "nodollar", "zz$00", "00$zz", "00$00$00"} {
		if _, err := passwordMatches("x", stored); err == nil {
			t.Errorf("%q: expected an error", stored)
		}
	}
}

func TestValidEmail(t *testing.T) {
	for email, want := range map[string]bool{
		"a@b": true, "a@b.c": true, "@b": false, "a@": false, "a@@b": false, "a@b@c": false,
		"a b@c": false, "a@b c": false, "a\t@b": false, "": false, "ünï@cödé.de": true,
	} {
		if validEmail(email) != want {
			t.Errorf("validEmail(%q) = %v, want %v", email, !want, want)
		}
	}
}

func post(h http.Handler, path, body string) *httptest.ResponseRecorder {
	req := httptest.NewRequest("POST", path, strings.NewReader(body))
	rec := httptest.NewRecorder()
	h.ServeHTTP(rec, req)
	return rec
}

// These requests are refused before the database is touched.
func TestRejectsBadInputWithoutDatabase(t *testing.T) {
	h := (&Server{hashing: make(chan struct{}, 1)}).Handler()
	long := strings.Repeat("a", 257)
	for _, c := range []struct {
		path, body string
		status     int
	}{
		{"/api/auth/signup", ``, 400},
		{"/api/auth/signup", `[]`, 400},
		{"/api/auth/signup", `{"email":"a@b"}`, 400},
		{"/api/auth/signup", `{"email":1,"password":"password1"}`, 400},
		{"/api/auth/signup", `{"email":"a@b","password":5}`, 400},
		{"/api/auth/signup", `{"email":"nope","password":"password1"}`, 400},
		{"/api/auth/signup", `{"email":"a@b","password":"short"}`, 400},
		{"/api/auth/signup", `{"email":"a@b","password":"` + long + `"}`, 400},
		{"/api/auth/signin", `{"email":"a@b"}`, 400},
		{"/api/auth/signin", `{"email":"` + strings.Repeat("a", 252) + `@b.c","password":"x"}`, 400},
		{"/api/auth/signin", `{"email":"a@b","password":"` + strings.Repeat("x", 20000) + `"}`, 413},
		{"/api/auth/signup", `{"email":"a@b","password":"password1"} garbage`, 400},
		{"/api/auth/signup", `{"email":"a@b","password":"password1"}{}`, 400},
		{"/api/auth/signup", `{"email":"a@b","password":"short"}   ` + strings.Repeat(" ", 20000), 413},
	} {
		rec := post(h, c.path, c.body)
		if rec.Code != c.status {
			t.Errorf("%s %.40s: status %d, want %d", c.path, c.body, rec.Code, c.status)
		}
		if !strings.Contains(rec.Body.String(), `"error"`) {
			t.Errorf("%s %.40s: no error message in %q", c.path, c.body, rec.Body)
		}
	}
	req := httptest.NewRequest("GET", "/api/auth/signup", nil)
	rec := httptest.NewRecorder()
	h.ServeHTTP(rec, req)
	if rec.Code != http.StatusMethodNotAllowed {
		t.Errorf("GET signup: %d", rec.Code)
	}
}

func TestVerifyWithoutCookie(t *testing.T) {
	h := (&Server{}).Handler()
	for path, want := range map[string]int{"/api/auth/verify": 401, "/api/auth/me": 401} {
		rec := httptest.NewRecorder()
		h.ServeHTTP(rec, httptest.NewRequest("GET", path, nil))
		if rec.Code != want {
			t.Errorf("%s: %d, want %d", path, rec.Code, want)
		}
	}
}

// testServer returns a server on a schema of its own in the database TEST_DATABASE_URL names, or
// skips the test when it is not set. The test works in that schema, so a database with real
// accounts is left alone.
func testServer(t *testing.T) (*Server, *pgxpool.Pool) {
	t.Helper()
	url := os.Getenv("TEST_DATABASE_URL")
	if url == "" {
		t.Skip("TEST_DATABASE_URL is not set")
	}
	ctx := context.Background()
	schema := fmt.Sprintf("kubedrill_test_%d", time.Now().UnixNano())
	admin, err := pgxpool.New(ctx, url)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(admin.Close)
	if _, err := admin.Exec(ctx, "CREATE SCHEMA "+schema); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { admin.Exec(ctx, "DROP SCHEMA "+schema+" CASCADE") })
	cfg, err := pgxpool.ParseConfig(url)
	if err != nil {
		t.Fatal(err)
	}
	cfg.ConnConfig.RuntimeParams["search_path"] = schema
	db, err := pgxpool.NewWithConfig(ctx, cfg)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(db.Close)
	srv, err := New(ctx, db)
	if err != nil {
		t.Fatal(err)
	}
	return srv, db
}

// Runs against a real PostgreSQL when TEST_DATABASE_URL is set, else is skipped.
func TestFlowWithPostgres(t *testing.T) {
	srv, db := testServer(t)
	ctx := context.Background()
	h := srv.Handler()

	// An account created by the Python service, inserted as it would have been.
	db.Exec(ctx, "INSERT INTO users (email, password_hash) VALUES ('old@example.com', $1)", pythonHashes[0].stored)
	rec := post(h, "/api/auth/signin", `{"email":" OLD@Example.com ","password":"`+pythonHashes[0].password+`"}`)
	if rec.Code != 200 || !strings.Contains(rec.Body.String(), `"email":"old@example.com"`) {
		t.Fatalf("existing account: %d %s", rec.Code, rec.Body)
	}

	rec = post(h, "/api/auth/signup", `{"email":"New@Example.com","password":"password1"}`)
	if rec.Code != 201 {
		t.Fatalf("signup: %d %s", rec.Code, rec.Body)
	}
	cookie := rec.Result().Cookies()[0]
	if cookie.Name != CookieName || !cookie.HttpOnly || cookie.SameSite != http.SameSiteStrictMode || cookie.MaxAge != 30*86400 || cookie.Path != "/" {
		t.Fatalf("cookie: %+v", cookie)
	}
	if rec = post(h, "/api/auth/signup", `{"email":"new@example.com","password":"password1"}`); rec.Code != 409 {
		t.Fatalf("duplicate: %d", rec.Code)
	}
	for _, body := range []string{`{"email":"new@example.com","password":"wrong-password"}`, `{"email":"ghost@example.com","password":"password1"}`} {
		if rec = post(h, "/api/auth/signin", body); rec.Code != 401 || !strings.Contains(rec.Body.String(), "Wrong email or password.") {
			t.Fatalf("signin %s: %d %s", body, rec.Code, rec.Body)
		}
	}

	get := func(path string) *httptest.ResponseRecorder {
		req := httptest.NewRequest("GET", path, nil)
		req.AddCookie(cookie)
		rec := httptest.NewRecorder()
		h.ServeHTTP(rec, req)
		return rec
	}
	if rec = get("/api/auth/verify"); rec.Code != 204 {
		t.Fatalf("verify: %d", rec.Code)
	}
	if rec = get("/api/auth/me"); rec.Code != 200 || rec.Header().Get("Cache-Control") != "no-store" ||
		!strings.Contains(rec.Body.String(), `"email":"new@example.com"`) {
		t.Fatalf("me: %d %s", rec.Code, rec.Body)
	}

	req := httptest.NewRequest("POST", "/api/auth/signout", nil)
	req.AddCookie(cookie)
	out := httptest.NewRecorder()
	h.ServeHTTP(out, req)
	if out.Code != 204 || out.Result().Cookies()[0].MaxAge != -1 {
		t.Fatalf("signout: %d %v", out.Code, out.Result().Cookies())
	}
	if rec = get("/api/auth/verify"); rec.Code != 401 {
		t.Fatalf("verify after signout: %d", rec.Code)
	}

	// An expired session is refused and purged by the next sign-in.
	rec = post(h, "/api/auth/signin", `{"email":"new@example.com","password":"password1"}`)
	cookie = rec.Result().Cookies()[0]
	db.Exec(ctx, "UPDATE sessions SET expires_at = now() - interval '1 second'")
	if rec = get("/api/auth/verify"); rec.Code != 401 {
		t.Fatalf("expired session accepted: %d", rec.Code)
	}
	post(h, "/api/auth/signin", `{"email":"old@example.com","password":"`+pythonHashes[0].password+`"}`)
	var n int
	db.QueryRow(ctx, "SELECT count(*) FROM sessions WHERE expires_at <= now()").Scan(&n)
	if n != 0 {
		t.Fatalf("%d expired sessions were not purged", n)
	}
}

// The progress API is served by this binary and learns the user from the session cookie.
func TestProgressUsesTheSessionCookie(t *testing.T) {
	srv, _ := testServer(t)
	h := srv.Handler()
	signup := func(email string) *http.Cookie {
		rec := post(h, "/api/auth/signup", `{"email":"`+email+`","password":"password1"}`)
		if rec.Code != 201 {
			t.Fatalf("signup %s: %d %s", email, rec.Code, rec.Body)
		}
		return rec.Result().Cookies()[0]
	}
	do := func(c *http.Cookie, method, path, body string) *httptest.ResponseRecorder {
		req := httptest.NewRequest(method, path, strings.NewReader(body))
		if c != nil {
			req.AddCookie(c)
		}
		rec := httptest.NewRecorder()
		h.ServeHTTP(rec, req)
		return rec
	}
	alice, bob := signup("alice@example.com"), signup("bob@example.com")

	if rec := do(nil, "GET", "/api/progress/all", ""); rec.Code != 401 {
		t.Fatalf("signed out: %d", rec.Code)
	}
	if rec := do(&http.Cookie{Name: CookieName, Value: "not-a-session"}, "GET", "/api/progress/all", ""); rec.Code != 401 {
		t.Fatalf("unknown session: %d", rec.Code)
	}
	if rec := do(alice, "PUT", "/api/progress/solved/helm-01-a", `{"minutes":3}`); rec.Code != 204 {
		t.Fatalf("alice saves: %d %s", rec.Code, rec.Body)
	}
	if rec := do(alice, "GET", "/api/progress/all", ""); rec.Code != 200 || !strings.Contains(rec.Body.String(), `"helm-01-a":{"minutes":3}`) {
		t.Fatalf("alice reads: %d %s", rec.Code, rec.Body)
	}
	if rec := do(bob, "GET", "/api/progress/all", ""); rec.Code != 200 || strings.Contains(rec.Body.String(), "helm-01-a") {
		t.Fatalf("bob sees alice's progress: %d %s", rec.Code, rec.Body)
	}
	// A header cannot stand in for the cookie.
	req := httptest.NewRequest("GET", "/api/progress/all", nil)
	req.Header.Set("X-User-Id", "1")
	rec := httptest.NewRecorder()
	h.ServeHTTP(rec, req)
	if rec.Code != 401 {
		t.Fatalf("header identity accepted: %d", rec.Code)
	}
}
