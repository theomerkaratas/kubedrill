package auth

import (
	"context"
	"encoding/json"
	"errors"
	"io"
	"log"
	"net/http"
	"strings"
	"unicode"
	"unicode/utf8"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgconn"
	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/theomerkaratas/kubedrill/backend/internal/progress"
)

const (
	CookieName    = "kubedrill_session"
	sessionDays   = 30
	minPassword   = 8
	maxPassword   = 256
	maxEmail      = 254
	maxBody       = 16 * 1024
	maxHashing    = 4 // scrypt uses 16 MiB: bound how many run at once
	uniqueViolate = "23505"
)

const schema = `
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
`

// Server serves /api/auth/*.
type Server struct {
	db      *pgxpool.Pool
	hashing chan struct{}
	dummy   string // hashed for unknown emails, so timing doesn't reveal which accounts exist
	limits  *limits
	// Saved progress, under /api/progress/. It asks this server who the caller is.
	progress *progress.Server
}

// New creates the schema if needed and returns the server.
func New(ctx context.Context, db *pgxpool.Pool) (*Server, error) {
	if _, err := db.Exec(ctx, schema); err != nil {
		return nil, err
	}
	s := &Server{db: db, hashing: make(chan struct{}, maxHashing), limits: newLimits()}
	var err error
	if s.progress, err = progress.New(ctx, db, s.identify); err != nil {
		return nil, err
	}
	token, err := newToken()
	if err != nil {
		return nil, err
	}
	if s.dummy, err = hashPassword(token); err != nil {
		return nil, err
	}
	return s, nil
}

func (s *Server) Handler() http.Handler {
	mux := http.NewServeMux()
	mux.HandleFunc("POST /api/auth/signup", s.signup)
	mux.HandleFunc("POST /api/auth/signin", s.signin)
	mux.HandleFunc("POST /api/auth/signout", s.signout)
	mux.HandleFunc("GET /api/auth/me", s.me)
	mux.HandleFunc("GET /api/auth/verify", s.verify)
	if s.progress != nil {
		mux.Handle("/api/progress/", s.progress.Handler())
	}
	return mux
}

func writeJSON(w http.ResponseWriter, status int, body any) {
	w.Header().Set("Content-Type", "application/json; charset=utf-8")
	w.WriteHeader(status)
	json.NewEncoder(w).Encode(body)
}

func fail(w http.ResponseWriter, status int, message string) {
	writeJSON(w, status, map[string]string{"error": message})
}

// internalError logs the cause and answers 500 without leaking it.
func internalError(w http.ResponseWriter, what string, err error) {
	log.Printf("auth: %s: %v", what, err)
	fail(w, http.StatusInternalServerError, "Something went wrong on the server.")
}

// credentials reads {email, password}. ok is false for anything malformed; tooBig for an oversized body.
func credentials(w http.ResponseWriter, r *http.Request) (email, password string, ok, tooBig bool) {
	var body struct {
		Email    *string `json:"email"`
		Password *string `json:"password"`
	}
	dec := json.NewDecoder(http.MaxBytesReader(w, r.Body, maxBody))
	err := dec.Decode(&body)
	if err == nil {
		// Nothing but whitespace may follow the document, as when the whole body was parsed at once.
		if _, err = dec.Token(); err == io.EOF {
			err = nil
		} else if err == nil {
			err = errors.New("trailing data after the JSON document")
		}
	}
	if err != nil {
		var big *http.MaxBytesError
		return "", "", false, errors.As(err, &big)
	}
	if body.Email == nil || body.Password == nil {
		return "", "", false, false
	}
	email = strings.ToLower(strings.TrimFunc(*body.Email, unicode.IsSpace))
	password = *body.Password
	if utf8.RuneCountInString(password) > maxPassword || utf8.RuneCountInString(email) > maxEmail {
		return "", "", false, false
	}
	return email, password, true, false
}

// scrypt runs f, holding one of the hashing slots.
func (s *Server) withSlot(ctx context.Context, f func()) error {
	select {
	case s.hashing <- struct{}{}:
	case <-ctx.Done():
		return ctx.Err()
	}
	defer func() { <-s.hashing }()
	f()
	return nil
}

func (s *Server) hash(ctx context.Context, password string) (out string, err error) {
	if werr := s.withSlot(ctx, func() { out, err = hashPassword(password) }); werr != nil {
		return "", werr
	}
	return out, err
}

func (s *Server) matches(ctx context.Context, password, stored string) (ok bool, err error) {
	if werr := s.withSlot(ctx, func() { ok, err = passwordMatches(password, stored) }); werr != nil {
		return false, werr
	}
	return ok, err
}

func (s *Server) startSession(w http.ResponseWriter, r *http.Request, userID int64, email string, status int) {
	ctx := r.Context()
	token, err := newToken()
	if err != nil {
		internalError(w, "token", err)
		return
	}
	if _, err := s.db.Exec(ctx, "DELETE FROM sessions WHERE expires_at <= now()"); err != nil {
		internalError(w, "purge sessions", err)
		return
	}
	if _, err := s.db.Exec(ctx, "INSERT INTO sessions VALUES ($1, $2, now() + make_interval(days => $3))",
		tokenHash(token), userID, sessionDays); err != nil {
		internalError(w, "insert session", err)
		return
	}
	http.SetCookie(w, &http.Cookie{Name: CookieName, Value: token, MaxAge: sessionDays * 86400, Path: "/",
		HttpOnly: true, SameSite: http.SameSiteStrictMode})
	writeJSON(w, status, map[string]any{"id": userID, "email": email})
}

func (s *Server) signup(w http.ResponseWriter, r *http.Request) {
	if !s.allowClient(w, r) {
		return
	}
	email, password, ok, tooBig := credentials(w, r)
	if tooBig {
		fail(w, http.StatusRequestEntityTooLarge, "The request is too large.")
		return
	}
	if !ok || !validEmail(email) {
		fail(w, http.StatusBadRequest, "Enter a valid email address and a password.")
		return
	}
	if utf8.RuneCountInString(password) < minPassword {
		fail(w, http.StatusBadRequest, "The password needs at least 8 characters.")
		return
	}
	stored, err := s.hash(r.Context(), password)
	if err != nil {
		internalError(w, "hash", err)
		return
	}
	var id int64
	err = s.db.QueryRow(r.Context(), "INSERT INTO users (email, password_hash) VALUES ($1, $2) RETURNING id",
		email, stored).Scan(&id)
	var pgErr *pgconn.PgError
	if errors.As(err, &pgErr) && pgErr.Code == uniqueViolate {
		fail(w, http.StatusConflict, "An account with this email already exists.")
		return
	}
	if err != nil {
		internalError(w, "insert user", err)
		return
	}
	s.startSession(w, r, id, email, http.StatusCreated)
}

func (s *Server) signin(w http.ResponseWriter, r *http.Request) {
	if !s.allowClient(w, r) {
		return
	}
	email, password, ok, tooBig := credentials(w, r)
	if tooBig {
		fail(w, http.StatusRequestEntityTooLarge, "The request is too large.")
		return
	}
	if !ok {
		fail(w, http.StatusBadRequest, "Enter your email address and password.")
		return
	}
	// Before the lookup and before scrypt: a refused request costs neither, known email or not.
	attempt, ok := s.allowEmail(w, email)
	if !ok {
		return
	}
	var (
		id     int64
		stored = s.dummy
	)
	err := s.db.QueryRow(r.Context(), "SELECT id, password_hash FROM users WHERE email = $1", email).Scan(&id, &stored)
	known := err == nil
	if err != nil && !errors.Is(err, pgx.ErrNoRows) {
		internalError(w, "find user", err)
		return
	}
	match, err := s.matches(r.Context(), password, stored)
	if err != nil {
		internalError(w, "verify password", err)
		return
	}
	if !known || !match {
		fail(w, http.StatusUnauthorized, "Wrong email or password.")
		return
	}
	s.attemptSucceeded(email, attempt)
	s.startSession(w, r, id, email, http.StatusOK)
}

func (s *Server) signout(w http.ResponseWriter, r *http.Request) {
	if c, err := r.Cookie(CookieName); err == nil && c.Value != "" {
		if _, err := s.db.Exec(r.Context(), "DELETE FROM sessions WHERE token_hash = $1", tokenHash(c.Value)); err != nil {
			internalError(w, "delete session", err)
			return
		}
	}
	http.SetCookie(w, &http.Cookie{Name: CookieName, Path: "/", MaxAge: -1})
	w.WriteHeader(http.StatusNoContent)
}

type user struct {
	ID    int64  `json:"id"`
	Email string `json:"email"`
}

// currentUser is nil without a valid session. A database error is returned as such, never as "signed out".
func (s *Server) currentUser(r *http.Request) (*user, error) {
	c, err := r.Cookie(CookieName)
	if err != nil || c.Value == "" {
		return nil, nil
	}
	var u user
	err = s.db.QueryRow(r.Context(), `SELECT u.id, u.email FROM sessions s JOIN users u ON u.id = s.user_id
		WHERE s.token_hash = $1 AND s.expires_at > now()`, tokenHash(c.Value)).Scan(&u.ID, &u.Email)
	if errors.Is(err, pgx.ErrNoRows) {
		return nil, nil
	}
	if err != nil {
		return nil, err
	}
	return &u, nil
}

// identify tells the progress API who is calling, from the session cookie, the way verify does.
func (s *Server) identify(r *http.Request) (userID int64, ok bool, err error) {
	u, err := s.currentUser(r)
	if err != nil || u == nil {
		return 0, false, err
	}
	return u.ID, true, nil
}

func (s *Server) me(w http.ResponseWriter, r *http.Request) {
	u, err := s.currentUser(r)
	if err != nil {
		internalError(w, "current user", err)
		return
	}
	if u == nil {
		fail(w, http.StatusUnauthorized, "Not signed in.")
		return
	}
	w.Header().Set("Cache-Control", "no-store")
	writeJSON(w, http.StatusOK, u)
}

func (s *Server) verify(w http.ResponseWriter, r *http.Request) {
	u, err := s.currentUser(r)
	if err != nil {
		internalError(w, "verify session", err)
		return
	}
	if u == nil {
		w.WriteHeader(http.StatusUnauthorized)
		return
	}
	w.WriteHeader(http.StatusNoContent)
}
