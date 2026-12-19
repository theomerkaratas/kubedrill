package auth

import (
	"context"
	"errors"
	"fmt"
	"net/http"
	"net/http/httptest"
	"net/netip"
	"strings"
	"testing"
	"time"
)

type clock struct{ t time.Time }

func (c *clock) now() time.Time          { return c.t }
func (c *clock) advance(d time.Duration) { c.t = c.t.Add(d) }

func testWindow(limit int, span time.Duration) (*window, *clock) {
	c := &clock{time.Unix(1_700_000_000, 0)}
	w := newWindow(limit, span)
	w.now = c.now
	return w, c
}

func TestWindowTable(t *testing.T) {
	type step struct {
		advance time.Duration
		key     string
		refund  bool
		ok      bool
		retry   time.Duration // checked when the step is refused
	}
	s := time.Second
	for _, tc := range []struct {
		name  string
		limit int
		span  time.Duration
		steps []step
	}{
		{"refuses past the limit and says when to retry", 2, 10 * s, []step{
			{0, "a", false, true, 0}, {3 * s, "a", false, true, 0}, {1 * s, "a", false, false, 6 * s},
		}},
		{"a refused event is not counted", 1, 10 * s, []step{
			{0, "a", false, true, 0}, {4 * s, "a", false, false, 6 * s}, {5 * s, "a", false, false, 1 * s}, {1 * s, "a", false, true, 0},
		}},
		{"keys are independent", 1, 10 * s, []step{
			{0, "a", false, true, 0}, {0, "b", false, true, 0}, {0, "a", false, false, 10 * s},
		}},
		{"the window slides rather than resets", 2, 10 * s, []step{
			{0, "a", false, true, 0}, {6 * s, "a", false, true, 0}, {5 * s, "a", false, true, 0}, {0, "a", false, false, 5 * s},
		}},
		{"a refund gives the slot back", 1, 10 * s, []step{
			{0, "a", false, true, 0}, {0, "a", true, true, 0}, {0, "a", false, true, 0}, {0, "a", false, false, 10 * s},
		}},
		{"refunding an unknown key is harmless", 1, 10 * s, []step{
			{0, "never", true, true, 0}, {0, "never", false, true, 0},
		}},
	} {
		t.Run(tc.name, func(t *testing.T) {
			w, c := testWindow(tc.limit, tc.span)
			last := map[string]uint64{}
			for i, st := range tc.steps {
				c.advance(st.advance)
				if st.refund {
					w.refund(st.key, last[st.key])
					continue
				}
				id, ok, retry := w.take(st.key)
				last[st.key] = id
				if ok != st.ok || (!ok && retry != st.retry) {
					t.Fatalf("step %d: ok=%v retry=%v, want ok=%v retry=%v", i, ok, retry, st.ok, st.retry)
				}
			}
		})
	}
}

// A refund removes the attempt it was taken for, not whichever is newest, and never one that has
// already expired.
func TestRefundIsPerReservation(t *testing.T) {
	w, c := testWindow(3, 10*time.Second)
	first, _, _ := w.take("a") // t=0, the request that will succeed
	c.advance(time.Second)
	w.take("a") // t=1, a failure still running when the first one finishes
	w.take("a") // t=1
	w.refund("a", first)
	if n := len(w.events["a"]); n != 2 {
		t.Fatalf("%d events kept, want the 2 failures", n)
	}
	c.advance(9500 * time.Millisecond) // t=10.5: the failures at t=1 are still inside the window
	if _, ok, retry := w.take("a"); !ok {
		t.Fatalf("refused with only 2 of 3 used (retry %v)", retry)
	}
	if _, ok, _ := w.take("a"); ok {
		t.Fatal("a failure expired early: the two from t=1 and one now fill the window")
	}

	// Expired reservations: a late refund must not take another attempt's slot.
	w, c = testWindow(2, 10*time.Second)
	old, _, _ := w.take("b")
	c.advance(11 * time.Second)
	w.take("b")
	w.refund("b", old)
	w.refund("b", 0) // untracked
	w.refund("nobody", 42)
	if n := len(w.events["b"]); n != 1 {
		t.Fatalf("%d events kept, want 1", n)
	}
}

func TestWindowForgetsExpiredKeys(t *testing.T) {
	w, c := testWindow(1, time.Minute)
	for i := range 50 {
		w.take(fmt.Sprint("k", i))
	}
	c.advance(2 * time.Minute)
	w.take("fresh") // sweeps
	if n := len(w.events); n != 1 {
		t.Fatalf("%d keys kept after everything expired, want 1", n)
	}
}

func TestWindowBoundsMemory(t *testing.T) {
	w, _ := testWindow(1, time.Hour)
	for i := range maxTracked + 10 {
		if _, ok, _ := w.take(fmt.Sprint("k", i)); !ok {
			t.Fatalf("a new key was refused at %d", i)
		}
	}
	if len(w.events) > maxTracked {
		t.Fatalf("%d keys tracked, cap is %d", len(w.events), maxTracked)
	}
	// A key that is already tracked is still limited.
	if _, ok, _ := w.take("k0"); ok {
		t.Fatal("a tracked key went past its limit")
	}
}

func proxyLimits(proxy string, addrs ...string) *limits {
	l := newLimits()
	l.proxy = proxy
	l.lookup = func(context.Context, string) ([]netip.Addr, error) {
		var out []netip.Addr
		for _, a := range addrs {
			out = append(out, netip.MustParseAddr(a))
		}
		return out, nil
	}
	return l
}

func TestClientKey(t *testing.T) {
	for _, tc := range []struct {
		name   string
		l      *limits
		remote string
		header string
		want   string
	}{
		{"peer address without a proxy", newLimits(), "192.0.2.7:5000", "", "192.0.2.7"},
		{"header ignored without a proxy", newLimits(), "192.0.2.7:5000", "198.51.100.1", "192.0.2.7"},
		{"header ignored from another peer", proxyLimits("frontend", "172.18.0.5"), "172.18.0.9:5000", "198.51.100.1", "172.18.0.9"},
		{"header believed from the proxy", proxyLimits("frontend", "172.18.0.5"), "172.18.0.5:5000", "198.51.100.1", "198.51.100.1"},
		{"proxy without a header", proxyLimits("frontend", "172.18.0.5"), "172.18.0.5:5000", "", "172.18.0.5"},
		{"garbage header from the proxy", proxyLimits("frontend", "172.18.0.5"), "172.18.0.5:5000", "not-an-ip", "172.18.0.5"},
		{"mapped addresses match", proxyLimits("frontend", "172.18.0.5"), "[::ffff:172.18.0.5]:5000", "198.51.100.1", "198.51.100.1"},
		{"IPv6 clients are counted by /64", proxyLimits("frontend", "172.18.0.5"), "172.18.0.5:5000", "2001:db8:1:2:aaaa:bbbb:cccc:dddd", "2001:db8:1:2::/64"},
		{"unknown nil limits", nil, "192.0.2.7:5000", "198.51.100.1", "192.0.2.7"},
	} {
		t.Run(tc.name, func(t *testing.T) {
			r := httptest.NewRequest("POST", "/api/auth/signin", nil)
			r.RemoteAddr = tc.remote
			if tc.header != "" {
				r.Header.Set(clientIPHead, tc.header)
			}
			if got := tc.l.clientKey(r); got != tc.want {
				t.Fatalf("got %q, want %q", got, tc.want)
			}
		})
	}
}

func TestTrustedLookupFailureTrustsNobody(t *testing.T) {
	l := newLimits()
	l.proxy = "frontend"
	calls := 0
	l.lookup = func(context.Context, string) ([]netip.Addr, error) { calls++; return nil, errors.New("no such host") }
	peer := netip.MustParseAddr("172.18.0.5")
	for range 3 {
		if l.trusted(context.Background(), peer) {
			t.Fatal("trusted although the name did not resolve")
		}
	}
	if calls != 1 {
		t.Fatalf("%d lookups, want 1 (a failure is remembered for a while)", calls)
	}
}

func TestTrustedLookupSurvivesCancelledRequest(t *testing.T) {
	l := newLimits()
	l.proxy = "frontend"
	l.lookup = func(ctx context.Context, _ string) ([]netip.Addr, error) {
		if err := ctx.Err(); err != nil {
			return nil, err
		}
		return []netip.Addr{netip.MustParseAddr("172.18.0.5")}, nil
	}
	ctx, cancel := context.WithCancel(context.Background())
	cancel() // the client of the first request is already gone
	if !l.trusted(ctx, netip.MustParseAddr("172.18.0.5")) {
		t.Fatal("a cancelled request left the proxy unresolved")
	}
	if !l.trusted(context.Background(), netip.MustParseAddr("172.18.0.5")) {
		t.Fatal("the proxy was not remembered")
	}
}

func TestTrustedDoesNotWaitForDNS(t *testing.T) {
	l := proxyLimits("frontend", "172.18.0.5")
	peer := netip.MustParseAddr("172.18.0.5")
	if !l.trusted(context.Background(), peer) {
		t.Fatal("first lookup")
	}
	// The cached answer is stale and the next lookup hangs until released.
	release := make(chan struct{})
	started := make(chan struct{}, 1)
	calls := 0
	l.lookup = func(context.Context, string) ([]netip.Addr, error) {
		calls++
		started <- struct{}{}
		<-release
		return []netip.Addr{peer}, nil
	}
	l.mu.Lock()
	l.at = time.Now().Add(-2 * trustedTTL)
	l.mu.Unlock()

	done := make(chan bool)
	go func() { done <- l.trusted(context.Background(), peer) }() // starts the refresh
	<-started
	for range 5 { // other requests answer from the stored addresses, at once
		got := make(chan bool, 1)
		go func() { got <- l.trusted(context.Background(), peer) }()
		select {
		case ok := <-got:
			if !ok {
				t.Fatal("stored addresses were not used during a refresh")
			}
		case <-time.After(2 * time.Second):
			t.Fatal("a request waited for the DNS refresh")
		}
	}
	close(release)
	if !<-done || calls != 1 {
		t.Fatalf("refresh result or count wrong (calls=%d)", calls)
	}
}

// These need no database: a request is refused before it reaches it.
func newLimitedServer() (*Server, http.Handler, *clock) {
	s := &Server{hashing: make(chan struct{}, 1), limits: newLimits()}
	c := &clock{time.Unix(1_700_000_000, 0)}
	s.limits.ip.now, s.limits.email.now = c.now, c.now
	return s, s.Handler(), c
}

func checkTooMany(t *testing.T, rec *httptest.ResponseRecorder, wantRetry string) {
	t.Helper()
	if rec.Code != http.StatusTooManyRequests {
		t.Fatalf("status %d %s, want 429", rec.Code, rec.Body)
	}
	if got := rec.Header().Get("Retry-After"); got != wantRetry {
		t.Fatalf("Retry-After %q, want %q", got, wantRetry)
	}
	if ct := rec.Header().Get("Content-Type"); !strings.HasPrefix(ct, "application/json") ||
		!strings.Contains(rec.Body.String(), `"error":"Too many attempts.`) {
		t.Fatalf("not the usual error shape: %q %s", ct, rec.Body)
	}
}

func TestIPLimitWithoutDatabase(t *testing.T) {
	for _, path := range []string{"/api/auth/signin", "/api/auth/signup"} {
		t.Run(path, func(t *testing.T) {
			_, h, c := newLimitedServer()
			for i := range ipLimit {
				if rec := post(h, path, `{}`); rec.Code != 400 {
					t.Fatalf("request %d: %d, want 400 (a bad request, not limited)", i, rec.Code)
				}
			}
			checkTooMany(t, post(h, path, `{}`), "60")
			c.advance(30 * time.Second)
			checkTooMany(t, post(h, path, `{}`), "30")
			c.advance(30 * time.Second)
			if rec := post(h, path, `{}`); rec.Code != 400 {
				t.Fatalf("after the window: %d, want 400", rec.Code)
			}
		})
	}
}

func TestIPLimitIsSharedAndPerClient(t *testing.T) {
	_, h, _ := newLimitedServer()
	for range ipLimit / 2 {
		post(h, "/api/auth/signin", `{}`)
		post(h, "/api/auth/signup", `{}`)
	}
	checkTooMany(t, post(h, "/api/auth/signup", `{}`), "60")
	other := httptest.NewRequest("POST", "/api/auth/signin", strings.NewReader(`{}`))
	other.RemoteAddr = "192.0.2.99:1"
	rec := httptest.NewRecorder()
	h.ServeHTTP(rec, other)
	if rec.Code != 400 {
		t.Fatalf("another client: %d, want 400", rec.Code)
	}
}

func TestEmailLimitWithoutDatabaseRefusesBeforeHashing(t *testing.T) {
	s, h, c := newLimitedServer()
	for range emailLimit {
		s.limits.email.take("victim@example.com")
	}
	// Every hashing slot is busy: had the request got as far as scrypt, it would block and fail.
	s.hashing <- struct{}{}
	body := `{"email":" Victim@Example.com ","password":"whatever-it-is"}`
	rec := post(h, "/api/auth/signin", body)
	checkTooMany(t, rec, "900")
	c.advance(14 * time.Minute)
	checkTooMany(t, post(h, "/api/auth/signin", body), "60")
	// Other emails are unaffected (this one has no database to reach, so only the status matters).
	other := post(h, "/api/auth/signin", `{"email":"someone@example.com"}`)
	if other.Code != 400 {
		t.Fatalf("other email: %d, want 400", other.Code)
	}
}

// The 429 path against a real PostgreSQL (skipped without TEST_DATABASE_URL).
func TestEmailLimitWithPostgres(t *testing.T) {
	s, _ := testServer(t)
	h := s.Handler()
	c := &clock{time.Unix(1_700_000_000, 0)}
	s.limits.ip.now, s.limits.email.now = c.now, c.now
	// The address limit has its own tests; keep it out of the way here.
	s.limits.ip = newWindow(1_000_000, time.Minute)

	if rec := post(h, "/api/auth/signup", `{"email":"user@example.com","password":"password1"}`); rec.Code != 201 {
		t.Fatalf("signup: %d %s", rec.Code, rec.Body)
	}
	signin := func(email, password string) *httptest.ResponseRecorder {
		return post(h, "/api/auth/signin", `{"email":"`+email+`","password":"`+password+`"}`)
	}

	// Failures count, for a known and an unknown email alike; a success takes its own attempt back.
	for i := range emailLimit - 1 {
		if rec := signin("user@example.com", "wrong-password"); rec.Code != 401 {
			t.Fatalf("failure %d: %d", i, rec.Code)
		}
	}
	if rec := signin("user@example.com", "password1"); rec.Code != 200 {
		t.Fatalf("the right password before the limit: %d %s", rec.Code, rec.Body)
	}
	if rec := signin("user@example.com", "wrong-password"); rec.Code != 401 { // the 10th failure
		t.Fatalf("10th failure: %d", rec.Code)
	}

	// Limit reached: even the right password is refused, and no scrypt runs (every slot is busy).
	for range cap(s.hashing) {
		s.hashing <- struct{}{}
	}
	rec := signin("user@example.com", "password1")
	checkTooMany(t, rec, "900")
	if len(rec.Result().Cookies()) != 0 {
		t.Fatal("a refused sign-in set a cookie")
	}
	for range cap(s.hashing) {
		<-s.hashing
	}

	// An unknown email is limited the same way, so the answer does not say which accounts exist.
	for i := range emailLimit {
		if rec := signin("ghost@example.com", "password1"); rec.Code != 401 {
			t.Fatalf("ghost %d: %d", i, rec.Code)
		}
	}
	checkTooMany(t, signin("ghost@example.com", "password1"), "900")

	// It recovers when the window has passed; the oldest failure expires first.
	c.advance(emailWindow)
	if rec := signin("user@example.com", "password1"); rec.Code != 200 {
		t.Fatalf("after the window: %d %s", rec.Code, rec.Body)
	}
	if rec := signin("ghost@example.com", "password1"); rec.Code != 401 {
		t.Fatalf("ghost after the window: %d", rec.Code)
	}
}
