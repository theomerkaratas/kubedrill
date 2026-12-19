package auth

import (
	"context"
	"net"
	"net/http"
	"net/netip"
	"strconv"
	"sync"
	"time"
)

// Limits on /api/auth/signin and /api/auth/signup. The counters live in memory, not in PostgreSQL:
// the service runs as one instance next to one lab, so nothing has to be shared; a rejected request
// costs a map lookup, with no database round trip and no new table to purge; and the counters only
// guard against online guessing, so losing them when the service restarts (which an attacker cannot
// cause) is harmless. The price is that they reset on restart and could not be shared by replicas.
const (
	ipLimit      = 30 // requests per client IP ...
	ipWindow     = time.Minute
	emailLimit   = 10 // sign-in attempts that did not succeed per email ...
	emailWindow  = 15 * time.Minute
	maxTracked   = 100_000 // keys per limiter: bounds the memory an attacker can make us use
	sweepEvery   = time.Minute
	trustedTTL   = 30 * time.Second
	clientIPHead = "X-Real-IP"
)

// event is one counted attempt. id lets its own request give it back, and nobody else's.
type event struct {
	at time.Time
	id uint64
}

// window is a sliding-window counter: it remembers when each of the last `limit` events happened.
type window struct {
	limit int
	span  time.Duration
	now   func() time.Time

	mu        sync.Mutex
	events    map[string][]event
	lastSweep time.Time
	nextID    uint64
}

func newWindow(limit int, span time.Duration) *window {
	return &window{limit: limit, span: span, now: time.Now, events: map[string][]event{}}
}

// live drops what has left the window and returns what is left.
func (w *window) live(key string, now time.Time) []event {
	ev := w.events[key]
	i := 0
	for i < len(ev) && !ev[i].at.After(now.Add(-w.span)) {
		i++
	}
	if i == len(ev) {
		delete(w.events, key)
		return nil
	}
	if i > 0 {
		ev = append(ev[:0], ev[i:]...)
		w.events[key] = ev
	}
	return ev
}

// sweep forgets every key whose events have all expired, at most once per sweepEvery.
func (w *window) sweep(now time.Time) {
	if now.Sub(w.lastSweep) < sweepEvery {
		return
	}
	w.lastSweep = now
	for key := range w.events {
		w.live(key, now)
	}
}

// take counts one event for key and returns its id (never 0). When key already has `limit` events in
// the window it counts nothing and returns how long until the oldest one expires.
func (w *window) take(key string) (id uint64, ok bool, retry time.Duration) {
	w.mu.Lock()
	defer w.mu.Unlock()
	now := w.now()
	w.sweep(now)
	ev := w.live(key, now)
	if len(ev) >= w.limit {
		return 0, false, ev[0].at.Add(w.span).Sub(now)
	}
	if ev == nil && len(w.events) >= maxTracked {
		return 0, true, 0 // full of live keys: stay open rather than lock everybody out (see SECURITY.md)
	}
	w.nextID++
	w.events[key] = append(ev, event{now, w.nextID})
	return w.nextID, true, 0
}

// refund takes back the event with this id, for an attempt that turned out to be fine. If it has
// expired, or was never tracked (id 0), nothing changes: other attempts are never removed instead.
func (w *window) refund(key string, id uint64) {
	if id == 0 {
		return
	}
	w.mu.Lock()
	defer w.mu.Unlock()
	ev := w.events[key]
	for i := range ev {
		if ev[i].id != id {
			continue
		}
		if len(ev) == 1 {
			delete(w.events, key)
		} else {
			w.events[key] = append(ev[:i], ev[i+1:]...)
		}
		return
	}
}

// limits holds both limiters. The zero *limits (nil) limits nothing.
type limits struct {
	ip    *window
	email *window

	proxy      string // host of the one peer allowed to say who the client is
	mu         sync.Mutex
	resolved   []netip.Addr
	at         time.Time
	refreshing bool // a lookup is in flight
	lookup     func(ctx context.Context, host string) ([]netip.Addr, error)
}

func newLimits() *limits {
	return &limits{
		ip:    newWindow(ipLimit, ipWindow),
		email: newWindow(emailLimit, emailWindow),
		lookup: func(ctx context.Context, host string) ([]netip.Addr, error) {
			return net.DefaultResolver.LookupNetIP(ctx, "ip", host)
		},
	}
}

// TrustProxy makes the service believe the X-Real-IP header, but only on requests that come from
// host (a name such as "frontend", or an address). Without it the header is ignored, so a client
// cannot choose its own address.
func (s *Server) TrustProxy(host string) {
	if s.limits == nil {
		s.limits = newLimits()
	}
	s.limits.proxy = host
}

// trusted reports whether peer is the proxy. The name is resolved again every trustedTTL, because
// the proxy's container may be recreated with another address. The lookup runs outside the lock and
// at most one at a time: other requests meanwhile use the addresses they already know (or trust
// nobody, before the first lookup has finished) instead of waiting for DNS.
func (l *limits) trusted(ctx context.Context, peer netip.Addr) bool {
	if l == nil || l.proxy == "" {
		return false
	}
	l.mu.Lock()
	addrs := l.resolved
	refresh := (addrs == nil || time.Since(l.at) > trustedTTL) && !l.refreshing
	if refresh {
		l.refreshing = true
	}
	l.mu.Unlock()

	if refresh {
		// Not tied to the request: if its client goes away, the answer is still good for the next one.
		cctx, cancel := context.WithTimeout(context.WithoutCancel(ctx), 2*time.Second)
		found, err := l.lookup(cctx, l.proxy)
		cancel()
		l.mu.Lock()
		switch {
		case err == nil:
			l.resolved, l.at = found, time.Now()
		case l.resolved == nil:
			// Never resolved: trust nobody, and don't ask again for trustedTTL.
			l.resolved, l.at = []netip.Addr{}, time.Now()
		default:
			l.at = time.Now() // keep the last known addresses
		}
		l.refreshing = false
		addrs = l.resolved
		l.mu.Unlock()
	}
	for _, a := range addrs {
		if a.Unmap() == peer.Unmap() {
			return true
		}
	}
	return false
}

// clientKey is the address requests are counted under: the peer's, or the one the trusted proxy
// reports. An IPv6 client is counted by its /64, since one host holds a whole prefix.
func (l *limits) clientKey(r *http.Request) string {
	var addr netip.Addr
	if ap, err := netip.ParseAddrPort(r.RemoteAddr); err == nil {
		addr = ap.Addr().Unmap()
	} else if a, err := netip.ParseAddr(r.RemoteAddr); err == nil {
		addr = a.Unmap()
	} else {
		return r.RemoteAddr
	}
	if l.trusted(r.Context(), addr) {
		if fwd, err := netip.ParseAddr(r.Header.Get(clientIPHead)); err == nil {
			addr = fwd.Unmap()
		}
	}
	if addr.Is6() {
		if p, err := addr.Prefix(64); err == nil {
			return p.String()
		}
	}
	return addr.String()
}

// tooMany answers 429 with Retry-After, in the error shape the other answers use.
func tooMany(w http.ResponseWriter, retry time.Duration) {
	secs := int((retry + time.Second - 1) / time.Second)
	if secs < 1 {
		secs = 1
	}
	w.Header().Set("Retry-After", strconv.Itoa(secs))
	fail(w, http.StatusTooManyRequests, "Too many attempts. Wait a moment and try again.")
}

// allowClient counts the request against its client's address. False means 429 was sent.
func (s *Server) allowClient(w http.ResponseWriter, r *http.Request) bool {
	if s.limits == nil {
		return true
	}
	_, ok, retry := s.limits.ip.take(s.limits.clientKey(r))
	if !ok {
		tooMany(w, retry)
	}
	return ok
}

// allowEmail counts a sign-in attempt for email, before any password is hashed. It is counted as a
// failure until the sign-in succeeds, so requests sent in parallel cannot slip past the limit; an
// unknown email counts the same as a known one, so the answer does not say which exist. The id is
// for attemptSucceeded.
func (s *Server) allowEmail(w http.ResponseWriter, email string) (id uint64, ok bool) {
	if s.limits == nil {
		return 0, true
	}
	id, ok, retry := s.limits.email.take(email)
	if !ok {
		tooMany(w, retry)
	}
	return id, ok
}

// attemptSucceeded takes this request's own attempt back, so only failures are held against the email.
func (s *Server) attemptSucceeded(email string, id uint64) {
	if s.limits != nil {
		s.limits.email.refund(email, id)
	}
}
