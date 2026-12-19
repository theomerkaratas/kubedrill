// Package progress stores what a signed-in user has solved and answered: the solved scenarios and
// questions with their results, the study sessions, and the answers of the multiple-choice quizzes.
// It is served by the auth binary under /api/progress/, which tells it who the caller is.
//
// Rows are keyed by user id and question id. Question ids are never changed, so they are safe keys.
// Everything is idempotent: the schema is CREATE TABLE IF NOT EXISTS, and every write can be sent twice.
package progress

import (
	"context"
	"encoding/json"
	"errors"
	"io"
	"log"
	"net/http"
	"regexp"
	"unicode/utf8"

	"github.com/jackc/pgx/v5/pgxpool"
)

const (
	maxBody       = 16 * 1024 // a single write
	maxImportBody = 2 << 20   // the one-time import of what a browser had stored
	maxClear      = 1000      // ids in one "clear answers"
	maxSolved     = 5000      // rows per user
	maxAnswers    = 5000      // rows per user
	maxAttempts   = 5000      // rows per user
	maxSessions   = 500       // newest kept, as the browser did
	maxSessionIDs = 2000      // solved / answered ids inside one session
	maxText       = 2000      // an answer's text
)

const schema = `
CREATE TABLE IF NOT EXISTS progress_solved (
  user_id     bigint      NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  question_id text        NOT NULL,
  solved_at   timestamptz NOT NULL DEFAULT now(),
  minutes     integer,
  score       text,
  PRIMARY KEY (user_id, question_id)
);
CREATE TABLE IF NOT EXISTS progress_sessions (
  user_id bigint NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  id      text   NOT NULL,
  ended   bigint NOT NULL,
  data    jsonb  NOT NULL,
  PRIMARY KEY (user_id, id)
);
CREATE INDEX IF NOT EXISTS progress_sessions_newest ON progress_sessions (user_id, ended DESC);
CREATE TABLE IF NOT EXISTS progress_answers (
  user_id     bigint      NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  question_id text        NOT NULL,
  text        text        NOT NULL,
  correct     boolean     NOT NULL,
  updated_at  timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, question_id)
);
CREATE TABLE IF NOT EXISTS progress_attempts (
  user_id     bigint NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  question_id text   NOT NULL,
  at          bigint NOT NULL,
  ok          integer NOT NULL,
  total       integer NOT NULL,
  PRIMARY KEY (user_id, question_id)
);
`

// Identify says who sent the request: ok is false when nobody is signed in. A database error is
// returned as such, never as "signed out".
type Identify func(r *http.Request) (userID int64, ok bool, err error)

// Server serves /api/progress/*.
type Server struct {
	db  *pgxpool.Pool
	who Identify
	max struct{ solved, answers, sessions, attempts int } // per user; the constants, smaller in tests
}

// New creates the tables if needed (the users table must exist) and returns the server.
func New(ctx context.Context, db *pgxpool.Pool, who Identify) (*Server, error) {
	if _, err := db.Exec(ctx, schema); err != nil {
		return nil, err
	}
	s := &Server{db: db, who: who}
	s.max.solved, s.max.answers, s.max.sessions, s.max.attempts = maxSolved, maxAnswers, maxSessions, maxAttempts
	return s, nil
}

func (s *Server) Handler() http.Handler {
	mux := http.NewServeMux()
	mux.HandleFunc("GET /api/progress/all", s.guard(s.all))
	mux.HandleFunc("PUT /api/progress/solved/{id}", s.guard(s.putSolved))
	mux.HandleFunc("PUT /api/progress/sessions/{id}", s.guard(s.putSession))
	mux.HandleFunc("PUT /api/progress/answers/{id}", s.guard(s.putAnswer))
	mux.HandleFunc("PUT /api/progress/attempts/{id}", s.guard(s.putAttempt))
	mux.HandleFunc("POST /api/progress/answers/clear", s.guard(s.clearAnswers))
	mux.HandleFunc("POST /api/progress/import", s.guard(s.importAll))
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

func internalError(w http.ResponseWriter, what string, err error) {
	log.Printf("progress: %s: %v", what, err)
	fail(w, http.StatusInternalServerError, "Something went wrong on the server.")
}

// guard runs f for a signed-in user only.
func (s *Server) guard(f func(w http.ResponseWriter, r *http.Request, user int64)) http.HandlerFunc {
	return func(w http.ResponseWriter, r *http.Request) {
		user, ok, err := s.who(r)
		if err != nil {
			internalError(w, "identify", err)
			return
		}
		if !ok {
			fail(w, http.StatusUnauthorized, "Not signed in.")
			return
		}
		f(w, r, user)
	}
}

var (
	questionID = regexp.MustCompile(`^[A-Za-z0-9_-]{1,120}$`)
	sessionID  = regexp.MustCompile(`^[A-Za-z0-9_-]{1,64}$`)
)

// decode reads one JSON document of at most limit bytes into v. An empty body leaves v as it is when
// emptyOK. It answers the error itself and returns false when the body is unusable.
func decode(w http.ResponseWriter, r *http.Request, limit int64, v any, emptyOK bool) bool {
	dec := json.NewDecoder(http.MaxBytesReader(w, r.Body, limit))
	err := dec.Decode(v)
	if err == io.EOF && emptyOK {
		return true
	}
	if err == nil {
		if _, err = dec.Token(); err == io.EOF {
			return true
		}
		err = errors.New("trailing data after the JSON document")
	}
	var big *http.MaxBytesError
	if errors.As(err, &big) {
		fail(w, http.StatusRequestEntityTooLarge, "The request is too large.")
	} else {
		fail(w, http.StatusBadRequest, "The request is not valid.")
	}
	return false
}

func tooMuch(w http.ResponseWriter) {
	fail(w, http.StatusRequestEntityTooLarge, "Too much progress is saved for this account.")
}

// Result is what a finished scenario or question took and scored.
type Result struct {
	Minutes *int    `json:"minutes,omitempty"`
	Score   *string `json:"score,omitempty"`
}

func (r Result) valid() bool {
	return (r.Minutes == nil || (*r.Minutes >= 0 && *r.Minutes <= 1_000_000)) &&
		(r.Score == nil || (utf8.ValidString(*r.Score) && len(*r.Score) <= 64))
}

// Answer is one chosen option of a multiple-choice question.
type Answer struct {
	Text    string `json:"text"`
	Correct bool   `json:"correct"`
}

func (a Answer) valid() bool { return utf8.ValidString(a.Text) && len(a.Text) <= maxText }

// Attempt is the latest check of a hands-on question that did not pass: when, and how many of its
// requirements were met (ok of total; 0 of 0 when the check does not say). The Review view lists them.
type Attempt struct {
	At    int64 `json:"at"`
	OK    int   `json:"ok"`
	Total int   `json:"total"`
}

func (a Attempt) valid() bool {
	return a.At >= 0 && a.At <= maxMillis && a.OK >= 0 && a.Total >= 0 && a.Total <= 1000 && a.OK <= a.Total
}

// Session is one study session, or one scored exam attempt.
type Session struct {
	ID          string   `json:"id"`
	ExamKey     string   `json:"examKey"`
	Exam        string   `json:"exam"`
	Area        string   `json:"area"`
	Topic       string   `json:"topic"`
	Total       int      `json:"total"`
	Started     int64    `json:"started"`
	Ended       int64    `json:"ended"`
	Solved      []string `json:"solved"`
	Answered    []string `json:"answered"`
	SolvedCount *int     `json:"solvedCount,omitempty"`
	Minutes     *int     `json:"minutes,omitempty"`
	Passed      *bool    `json:"passed,omitempty"`
}

const maxMillis = 1 << 53 // the largest integer a JavaScript number holds exactly

func shortText(s string, n int) bool { return utf8.ValidString(s) && len(s) <= n }

func (x *Session) valid() bool {
	if !sessionID.MatchString(x.ID) || !shortText(x.ExamKey, 32) || !shortText(x.Exam, 64) ||
		!shortText(x.Area, 64) || !shortText(x.Topic, 128) || x.Total < 0 || x.Total > 100_000 ||
		x.Started < 0 || x.Started > maxMillis || x.Ended < 0 || x.Ended > maxMillis ||
		len(x.Solved) > maxSessionIDs || len(x.Answered) > maxSessionIDs ||
		(x.SolvedCount != nil && (*x.SolvedCount < 0 || *x.SolvedCount > 100_000)) ||
		(x.Minutes != nil && (*x.Minutes < 0 || *x.Minutes > 1_000_000)) {
		return false
	}
	for _, list := range [][]string{x.Solved, x.Answered} {
		for _, id := range list {
			if !questionID.MatchString(id) {
				return false
			}
		}
	}
	if x.Solved == nil {
		x.Solved = []string{}
	}
	if x.Answered == nil {
		x.Answered = []string{}
	}
	return true
}

// Snapshot is everything saved for one user, and the shape of the import.
type Snapshot struct {
	Solved   map[string]Result  `json:"solved"`
	Sessions []Session          `json:"sessions"`
	Answers  map[string]Answer  `json:"answers"`
	Attempts map[string]Attempt `json:"attempts"`
}

func (s *Server) all(w http.ResponseWriter, r *http.Request, user int64) {
	snap, err := s.load(r.Context(), user)
	if err != nil {
		internalError(w, "load", err)
		return
	}
	w.Header().Set("Cache-Control", "no-store")
	writeJSON(w, http.StatusOK, snap)
}

func (s *Server) load(ctx context.Context, user int64) (*Snapshot, error) {
	snap := &Snapshot{Solved: map[string]Result{}, Sessions: []Session{}, Answers: map[string]Answer{}, Attempts: map[string]Attempt{}}
	rows, err := s.db.Query(ctx, "SELECT question_id, minutes, score FROM progress_solved WHERE user_id = $1", user)
	if err != nil {
		return nil, err
	}
	for rows.Next() {
		var id string
		var res Result
		if err := rows.Scan(&id, &res.Minutes, &res.Score); err != nil {
			rows.Close()
			return nil, err
		}
		snap.Solved[id] = res
	}
	if err := rows.Err(); err != nil {
		return nil, err
	}
	rows, err = s.db.Query(ctx, "SELECT data FROM progress_sessions WHERE user_id = $1 ORDER BY ended, id", user)
	if err != nil {
		return nil, err
	}
	for rows.Next() {
		var x Session
		if err := rows.Scan(&x); err != nil {
			rows.Close()
			return nil, err
		}
		snap.Sessions = append(snap.Sessions, x)
	}
	if err := rows.Err(); err != nil {
		return nil, err
	}
	rows, err = s.db.Query(ctx, "SELECT question_id, text, correct FROM progress_answers WHERE user_id = $1", user)
	if err != nil {
		return nil, err
	}
	for rows.Next() {
		var id string
		var a Answer
		if err := rows.Scan(&id, &a.Text, &a.Correct); err != nil {
			rows.Close()
			return nil, err
		}
		snap.Answers[id] = a
	}
	if err := rows.Err(); err != nil {
		return nil, err
	}
	rows, err = s.db.Query(ctx, "SELECT question_id, at, ok, total FROM progress_attempts WHERE user_id = $1", user)
	if err != nil {
		return nil, err
	}
	for rows.Next() {
		var id string
		var a Attempt
		if err := rows.Scan(&id, &a.At, &a.OK, &a.Total); err != nil {
			rows.Close()
			return nil, err
		}
		snap.Attempts[id] = a
	}
	return snap, rows.Err()
}

// Only the newest attempt of a question is kept; an older one, sent late, changes nothing.
const upsertAttempt = `
INSERT INTO progress_attempts (user_id, question_id, at, ok, total)
SELECT $1, $2, $3, $4, $5
WHERE EXISTS (SELECT 1 FROM progress_attempts WHERE user_id = $1 AND question_id = $2)
   OR (SELECT count(*) FROM progress_attempts WHERE user_id = $1) < $6
ON CONFLICT (user_id, question_id) DO UPDATE SET at = EXCLUDED.at, ok = EXCLUDED.ok, total = EXCLUDED.total
  WHERE progress_attempts.at <= EXCLUDED.at`

func (s *Server) putAttempt(w http.ResponseWriter, r *http.Request, user int64) {
	id := r.PathValue("id")
	var a Attempt
	if !questionID.MatchString(id) {
		fail(w, http.StatusBadRequest, "The request is not valid.")
		return
	}
	if !decode(w, r, maxBody, &a, false) {
		return
	}
	if !a.valid() {
		fail(w, http.StatusBadRequest, "The request is not valid.")
		return
	}
	tag, err := s.db.Exec(r.Context(), upsertAttempt, user, id, a.At, a.OK, a.Total, s.max.attempts)
	if err != nil {
		internalError(w, "save attempt", err)
		return
	}
	// Nothing changed: over the limit, or a newer attempt is already saved. Only the first is an error.
	if tag.RowsAffected() == 0 {
		var n int
		if err := s.db.QueryRow(r.Context(), "SELECT count(*) FROM progress_attempts WHERE user_id = $1 AND question_id = $2", user, id).Scan(&n); err != nil {
			internalError(w, "save attempt", err)
			return
		}
		if n == 0 {
			tooMuch(w)
			return
		}
	}
	w.WriteHeader(http.StatusNoContent)
}

const upsertSolved = `
INSERT INTO progress_solved (user_id, question_id, minutes, score)
SELECT $1, $2, $3, $4
WHERE EXISTS (SELECT 1 FROM progress_solved WHERE user_id = $1 AND question_id = $2)
   OR (SELECT count(*) FROM progress_solved WHERE user_id = $1) < $5
ON CONFLICT (user_id, question_id) DO UPDATE
  SET minutes = COALESCE(EXCLUDED.minutes, progress_solved.minutes),
      score   = COALESCE(EXCLUDED.score, progress_solved.score)`

func (s *Server) putSolved(w http.ResponseWriter, r *http.Request, user int64) {
	id := r.PathValue("id")
	var res Result
	if !questionID.MatchString(id) {
		fail(w, http.StatusBadRequest, "The request is not valid.")
		return
	}
	if !decode(w, r, maxBody, &res, true) {
		return
	}
	if !res.valid() {
		fail(w, http.StatusBadRequest, "The request is not valid.")
		return
	}
	tag, err := s.db.Exec(r.Context(), upsertSolved, user, id, res.Minutes, res.Score, s.max.solved)
	if err != nil {
		internalError(w, "save solved", err)
		return
	}
	if tag.RowsAffected() == 0 {
		tooMuch(w)
		return
	}
	w.WriteHeader(http.StatusNoContent)
}

func (s *Server) putAnswer(w http.ResponseWriter, r *http.Request, user int64) {
	id := r.PathValue("id")
	var a Answer
	if !questionID.MatchString(id) {
		fail(w, http.StatusBadRequest, "The request is not valid.")
		return
	}
	if !decode(w, r, maxBody, &a, false) {
		return
	}
	if !a.valid() {
		fail(w, http.StatusBadRequest, "The request is not valid.")
		return
	}
	tag, err := s.db.Exec(r.Context(), `
INSERT INTO progress_answers (user_id, question_id, text, correct)
SELECT $1, $2, $3, $4
WHERE EXISTS (SELECT 1 FROM progress_answers WHERE user_id = $1 AND question_id = $2)
   OR (SELECT count(*) FROM progress_answers WHERE user_id = $1) < $5
ON CONFLICT (user_id, question_id) DO UPDATE SET text = EXCLUDED.text, correct = EXCLUDED.correct, updated_at = now()`,
		user, id, a.Text, a.Correct, s.max.answers)
	if err != nil {
		internalError(w, "save answer", err)
		return
	}
	if tag.RowsAffected() == 0 {
		tooMuch(w)
		return
	}
	w.WriteHeader(http.StatusNoContent)
}

func (s *Server) clearAnswers(w http.ResponseWriter, r *http.Request, user int64) {
	var body struct {
		IDs []string `json:"ids"`
	}
	if !decode(w, r, maxBody, &body, false) {
		return
	}
	if len(body.IDs) > maxClear {
		fail(w, http.StatusBadRequest, "The request is not valid.")
		return
	}
	for _, id := range body.IDs {
		if !questionID.MatchString(id) {
			fail(w, http.StatusBadRequest, "The request is not valid.")
			return
		}
	}
	if _, err := s.db.Exec(r.Context(), "DELETE FROM progress_answers WHERE user_id = $1 AND question_id = ANY($2)",
		user, body.IDs); err != nil {
		internalError(w, "clear answers", err)
		return
	}
	w.WriteHeader(http.StatusNoContent)
}

const upsertSession = `
INSERT INTO progress_sessions (user_id, id, ended, data) VALUES ($1, $2, $3, $4)
ON CONFLICT (user_id, id) DO UPDATE SET ended = EXCLUDED.ended, data = EXCLUDED.data`

// Keeps the newest maxSessions, as the browser did.
const trimSessions = `
DELETE FROM progress_sessions WHERE user_id = $1 AND id NOT IN
  (SELECT id FROM progress_sessions WHERE user_id = $1 ORDER BY ended DESC, id DESC LIMIT $2)`

func (s *Server) putSession(w http.ResponseWriter, r *http.Request, user int64) {
	var x Session
	if !decode(w, r, maxBody, &x, false) {
		return
	}
	if x.ID != r.PathValue("id") || !x.valid() {
		fail(w, http.StatusBadRequest, "The request is not valid.")
		return
	}
	data, err := json.Marshal(x)
	if err != nil {
		internalError(w, "encode session", err)
		return
	}
	tx, err := s.db.Begin(r.Context())
	if err != nil {
		internalError(w, "begin", err)
		return
	}
	defer tx.Rollback(r.Context())
	if _, err := tx.Exec(r.Context(), upsertSession, user, x.ID, x.Ended, data); err != nil {
		internalError(w, "save session", err)
		return
	}
	if _, err := tx.Exec(r.Context(), trimSessions, user, s.max.sessions); err != nil {
		internalError(w, "trim sessions", err)
		return
	}
	if err := tx.Commit(r.Context()); err != nil {
		internalError(w, "commit", err)
		return
	}
	w.WriteHeader(http.StatusNoContent)
}

// importAll merges what a browser kept before progress was stored here. What is already on the server
// wins, and nothing is ever removed, so it can be sent again after a lost answer. Entries that are not
// valid, or do not fit the per-user limits, are skipped; the answer counts them.
func (s *Server) importAll(w http.ResponseWriter, r *http.Request, user int64) {
	var in Snapshot
	if !decode(w, r, maxImportBody, &in, false) {
		return
	}
	ctx := r.Context()
	tx, err := s.db.Begin(ctx)
	if err != nil {
		internalError(w, "begin", err)
		return
	}
	defer tx.Rollback(ctx)
	skipped := 0

	for id, res := range in.Solved {
		if !questionID.MatchString(id) || !res.valid() {
			skipped++
			continue
		}
		tag, err := tx.Exec(ctx, `
INSERT INTO progress_solved (user_id, question_id, minutes, score)
SELECT $1, $2, $3, $4
WHERE EXISTS (SELECT 1 FROM progress_solved WHERE user_id = $1 AND question_id = $2)
   OR (SELECT count(*) FROM progress_solved WHERE user_id = $1) < $5
ON CONFLICT (user_id, question_id) DO UPDATE
  SET minutes = COALESCE(progress_solved.minutes, EXCLUDED.minutes),
      score   = COALESCE(progress_solved.score, EXCLUDED.score)`,
			user, id, res.Minutes, res.Score, s.max.solved)
		if err != nil {
			internalError(w, "import solved", err)
			return
		}
		if tag.RowsAffected() == 0 {
			skipped++
		}
	}
	for _, x := range in.Sessions {
		if !x.valid() {
			skipped++
			continue
		}
		data, err := json.Marshal(x) // after valid(): nil lists are now empty ones
		if err != nil {
			skipped++
			continue
		}
		if _, err := tx.Exec(ctx, `INSERT INTO progress_sessions (user_id, id, ended, data) VALUES ($1, $2, $3, $4)
ON CONFLICT (user_id, id) DO NOTHING`, user, x.ID, x.Ended, data); err != nil {
			internalError(w, "import sessions", err)
			return
		}
	}
	if _, err := tx.Exec(ctx, trimSessions, user, s.max.sessions); err != nil {
		internalError(w, "trim sessions", err)
		return
	}
	for id, a := range in.Answers {
		if !questionID.MatchString(id) || !a.valid() {
			skipped++
			continue
		}
		// Already saved: the server wins. Over the limit: dropped, like a write past it.
		if _, err := tx.Exec(ctx, `
INSERT INTO progress_answers (user_id, question_id, text, correct)
SELECT $1, $2, $3, $4
WHERE (SELECT count(*) FROM progress_answers WHERE user_id = $1) < $5
ON CONFLICT (user_id, question_id) DO NOTHING`, user, id, a.Text, a.Correct, s.max.answers); err != nil {
			internalError(w, "import answers", err)
			return
		}
	}
	if err := tx.Commit(ctx); err != nil {
		internalError(w, "commit", err)
		return
	}
	snap, err := s.load(ctx, user)
	if err != nil {
		internalError(w, "load", err)
		return
	}
	w.Header().Set("Cache-Control", "no-store")
	writeJSON(w, http.StatusOK, map[string]any{"skipped": skipped, "progress": snap})
}
