package progress

import (
	"context"
	"encoding/json"
	"fmt"
	"net/http"
	"net/http/httptest"
	"os"
	"strconv"
	"strings"
	"testing"
	"time"

	"github.com/jackc/pgx/v5/pgxpool"
)

// The test server knows who calls from a header: "X-User: 7".
func headerUser(r *http.Request) (int64, bool, error) {
	v := r.Header.Get("X-User")
	if v == "" {
		return 0, false, nil
	}
	id, err := strconv.ParseInt(v, 10, 64)
	return id, err == nil, err
}

func call(h http.Handler, user, method, path, body string) *httptest.ResponseRecorder {
	req := httptest.NewRequest(method, path, strings.NewReader(body))
	if user != "" {
		req.Header.Set("X-User", user)
	}
	rec := httptest.NewRecorder()
	h.ServeHTTP(rec, req)
	return rec
}

func TestSignedOutIsRefusedWithoutDatabase(t *testing.T) {
	h := (&Server{who: headerUser}).Handler()
	for _, c := range []struct{ method, path string }{
		{"GET", "/api/progress/all"}, {"PUT", "/api/progress/solved/a"}, {"PUT", "/api/progress/sessions/a"},
		{"PUT", "/api/progress/answers/a"}, {"POST", "/api/progress/answers/clear"}, {"POST", "/api/progress/import"},
	} {
		rec := call(h, "", c.method, c.path, `{}`)
		if rec.Code != 401 || !strings.Contains(rec.Body.String(), `"error":"Not signed in."`) {
			t.Errorf("%s %s: %d %s", c.method, c.path, rec.Code, rec.Body)
		}
	}
}

// These are refused before the database is touched (there is none).
func TestRejectsBadInputWithoutDatabase(t *testing.T) {
	h := (&Server{who: headerUser}).Handler()
	long := strings.Repeat("a", 121)
	session := func(id string) string {
		return `{"id":"` + id + `","examKey":"cka","exam":"CKA","area":"Exam","topic":"t","total":1,"started":1,"ended":2,"solved":[],"answered":[]}`
	}
	big := `{"text":"` + strings.Repeat("x", maxBody) + `","correct":true}`
	for _, c := range []struct {
		name, method, path, body string
		status                   int
	}{
		{"id with a slash-like char", "PUT", "/api/progress/solved/a.b", `{}`, 400},
		{"id too long", "PUT", "/api/progress/solved/" + long, `{}`, 400},
		{"result not JSON", "PUT", "/api/progress/solved/a", `nope`, 400},
		{"negative minutes", "PUT", "/api/progress/solved/a", `{"minutes":-1}`, 400},
		{"score too long", "PUT", "/api/progress/solved/a", `{"score":"` + strings.Repeat("x", 65) + `"}`, 400},
		{"trailing data", "PUT", "/api/progress/solved/a", `{} {}`, 400},
		{"answer needs a body", "PUT", "/api/progress/answers/a", ``, 400},
		{"answer too big", "PUT", "/api/progress/answers/a", big, 413},
		{"session id differs from the path", "PUT", "/api/progress/sessions/a", session("b"), 400},
		{"session id with a bad char", "PUT", "/api/progress/sessions/a%20b", session("a b"), 400},
		{"session ids list holds a bad id", "PUT", "/api/progress/sessions/a",
			strings.Replace(session("a"), `"solved":[]`, `"solved":["bad id"]`, 1), 400},
		{"session negative total", "PUT", "/api/progress/sessions/a", strings.Replace(session("a"), `"total":1`, `"total":-1`, 1), 400},
		{"attempt with ok above total", "PUT", "/api/progress/attempts/a", `{"at":1,"ok":3,"total":2}`, 400},
		{"attempt with a negative time", "PUT", "/api/progress/attempts/a", `{"at":-1,"ok":0,"total":0}`, 400},
		{"attempt with a bad id", "PUT", "/api/progress/attempts/a.b", `{"at":1,"ok":0,"total":1}`, 400},
		{"attempt needs a body", "PUT", "/api/progress/attempts/a", ``, 400},
		{"clear with a bad id", "POST", "/api/progress/answers/clear", `{"ids":["ok","not ok"]}`, 400},
		{"clear with too many ids", "POST", "/api/progress/answers/clear", `{"ids":[` + strings.Repeat(`"a",`, maxClear) + `"a"]}`, 400},
		{"import too big", "POST", "/api/progress/import", `{"solved":{},"pad":"` + strings.Repeat("x", maxImportBody) + `"}`, 413},
		{"wrong method", "DELETE", "/api/progress/solved/a", ``, 405},
	} {
		t.Run(c.name, func(t *testing.T) {
			if rec := call(h, "1", c.method, c.path, c.body); rec.Code != c.status {
				t.Fatalf("%d %s, want %d", rec.Code, rec.Body, c.status)
			}
		})
	}
}

// Runs against a real PostgreSQL when TEST_DATABASE_URL is set, else is skipped. The test works in a
// schema of its own, with a stand-in users table, so a database with real accounts is left alone.
func testServer(t *testing.T) (*Server, *pgxpool.Pool) {
	t.Helper()
	url := os.Getenv("TEST_DATABASE_URL")
	if url == "" {
		t.Skip("TEST_DATABASE_URL is not set")
	}
	ctx := context.Background()
	schema := fmt.Sprintf("kubedrill_progress_test_%d", time.Now().UnixNano())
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
	if _, err := db.Exec(ctx, "CREATE TABLE users (id bigint PRIMARY KEY)"); err != nil {
		t.Fatal(err)
	}
	if _, err := db.Exec(ctx, "INSERT INTO users VALUES (1), (2)"); err != nil {
		t.Fatal(err)
	}
	s, err := New(ctx, db, headerUser)
	if err != nil {
		t.Fatal(err)
	}
	if _, err := New(ctx, db, headerUser); err != nil { // the schema is idempotent
		t.Fatalf("second New: %v", err)
	}
	return s, db
}

func snapshot(t *testing.T, h http.Handler, user string) Snapshot {
	t.Helper()
	rec := call(h, user, "GET", "/api/progress/all", "")
	if rec.Code != 200 || rec.Header().Get("Cache-Control") != "no-store" {
		t.Fatalf("GET all: %d %v", rec.Code, rec.Header())
	}
	var snap Snapshot
	if err := json.Unmarshal(rec.Body.Bytes(), &snap); err != nil {
		t.Fatalf("%v: %s", err, rec.Body)
	}
	return snap
}

func mustCode(t *testing.T, rec *httptest.ResponseRecorder, want int) {
	t.Helper()
	if rec.Code != want {
		t.Fatalf("%d %s, want %d", rec.Code, rec.Body, want)
	}
}

func sessionJSON(id string, ended int64) string {
	return fmt.Sprintf(`{"id":%q,"examKey":"cka","exam":"CKA","area":"Helm","topic":"Helm","total":3,"started":%d,"ended":%d,"solved":["helm-01-a"],"answered":[]}`,
		id, ended-1000, ended)
}

func TestSolvedResultsAndIsolation(t *testing.T) {
	s, _ := testServer(t)
	h := s.Handler()

	if snap := snapshot(t, h, "1"); len(snap.Solved)+len(snap.Sessions)+len(snap.Answers) != 0 {
		t.Fatalf("a new user is not empty: %+v", snap)
	}
	mustCode(t, call(h, "1", "PUT", "/api/progress/solved/helm-01-a", ``), 204) // a plain mark
	mustCode(t, call(h, "1", "PUT", "/api/progress/solved/helm-01-a", `{"minutes":7,"score":"3 / 3 checks"}`), 204)
	mustCode(t, call(h, "1", "PUT", "/api/progress/solved/helm-01-a", ``), 204)              // sent again: keeps the result
	mustCode(t, call(h, "1", "PUT", "/api/progress/solved/helm-01-a", `{"minutes":5}`), 204) // a new result replaces the minutes
	snap := snapshot(t, h, "1")
	got := snap.Solved["helm-01-a"]
	if got.Minutes == nil || *got.Minutes != 5 || got.Score == nil || *got.Score != "3 / 3 checks" || len(snap.Solved) != 1 {
		t.Fatalf("solved: %+v", snap.Solved)
	}
	if other := snapshot(t, h, "2"); len(other.Solved) != 0 {
		t.Fatalf("user 2 sees user 1's progress: %+v", other)
	}
}

func TestSessionsUpsertAndTrim(t *testing.T) {
	s, _ := testServer(t)
	s.max.sessions = 3
	h := s.Handler()
	for i := 1; i <= 4; i++ {
		mustCode(t, call(h, "1", "PUT", fmt.Sprintf("/api/progress/sessions/s%d", i), sessionJSON(fmt.Sprintf("s%d", i), int64(i)*10_000)), 204)
	}
	snap := snapshot(t, h, "1")
	if len(snap.Sessions) != 3 || snap.Sessions[0].ID != "s2" || snap.Sessions[2].ID != "s4" {
		t.Fatalf("the newest 3, oldest first, want s2 s3 s4: %+v", snap.Sessions)
	}
	// The same session sent again, longer, is one row.
	mustCode(t, call(h, "1", "PUT", "/api/progress/sessions/s4", strings.Replace(sessionJSON("s4", 99_000), `"answered":[]`, `"answered":["q-1"]`, 1)), 204)
	snap = snapshot(t, h, "1")
	if len(snap.Sessions) != 3 || snap.Sessions[2].Ended != 99_000 || len(snap.Sessions[2].Answered) != 1 {
		t.Fatalf("upsert: %+v", snap.Sessions)
	}
	// An exam attempt keeps its optional fields.
	exam := `{"id":"e1","examKey":"cka","exam":"CKA","area":"Exam","topic":"Simulator 1","total":17,"started":1,"ended":200000,"solvedCount":12,"minutes":90,"passed":true}`
	mustCode(t, call(h, "1", "PUT", "/api/progress/sessions/e1", exam), 204)
	for _, x := range snapshot(t, h, "1").Sessions {
		if x.ID == "e1" && (x.SolvedCount == nil || *x.SolvedCount != 12 || x.Passed == nil || !*x.Passed || x.Solved == nil) {
			t.Fatalf("exam: %+v", x)
		}
	}
}

func TestAnswersPutAndClear(t *testing.T) {
	s, _ := testServer(t)
	h := s.Handler()
	mustCode(t, call(h, "1", "PUT", "/api/progress/answers/q-1", `{"text":"Pods","correct":true}`), 204)
	mustCode(t, call(h, "1", "PUT", "/api/progress/answers/q-2", `{"text":"Nodes","correct":false}`), 204)
	mustCode(t, call(h, "1", "PUT", "/api/progress/answers/q-2", `{"text":"Pods","correct":true}`), 204) // a new answer replaces
	mustCode(t, call(h, "2", "PUT", "/api/progress/answers/q-1", `{"text":"other","correct":false}`), 204)
	snap := snapshot(t, h, "1")
	if len(snap.Answers) != 2 || !snap.Answers["q-2"].Correct || snap.Answers["q-1"].Text != "Pods" {
		t.Fatalf("answers: %+v", snap.Answers)
	}
	mustCode(t, call(h, "1", "POST", "/api/progress/answers/clear", `{"ids":["q-1","never-answered"]}`), 204)
	if snap = snapshot(t, h, "1"); len(snap.Answers) != 1 || snap.Answers["q-2"].Text != "Pods" {
		t.Fatalf("after clear: %+v", snap.Answers)
	}
	if other := snapshot(t, h, "2"); other.Answers["q-1"].Text != "other" {
		t.Fatalf("clearing user 1's answer touched user 2: %+v", other.Answers)
	}
}

func TestAttemptsKeepTheNewest(t *testing.T) {
	s, _ := testServer(t)
	s.max.attempts = 1
	h := s.Handler()
	mustCode(t, call(h, "1", "PUT", "/api/progress/attempts/lab-1", `{"at":100,"ok":1,"total":4}`), 204)
	mustCode(t, call(h, "1", "PUT", "/api/progress/attempts/lab-1", `{"at":200,"ok":3,"total":4}`), 204)
	mustCode(t, call(h, "1", "PUT", "/api/progress/attempts/lab-1", `{"at":150,"ok":0,"total":4}`), 204) // late: ignored
	mustCode(t, call(h, "1", "PUT", "/api/progress/attempts/lab-2", `{"at":1,"ok":0,"total":1}`), 413)   // over the limit
	mustCode(t, call(h, "2", "PUT", "/api/progress/attempts/lab-2", `{"at":1,"ok":0,"total":1}`), 204)
	snap := snapshot(t, h, "1")
	if a := snap.Attempts["lab-1"]; len(snap.Attempts) != 1 || a.At != 200 || a.OK != 3 {
		t.Fatalf("attempts: %+v", snap.Attempts)
	}
}

func TestQuotas(t *testing.T) {
	s, _ := testServer(t)
	s.max.solved, s.max.answers = 2, 2
	h := s.Handler()
	for _, id := range []string{"a", "b"} {
		mustCode(t, call(h, "1", "PUT", "/api/progress/solved/"+id, ``), 204)
		mustCode(t, call(h, "1", "PUT", "/api/progress/answers/"+id, `{"text":"x","correct":true}`), 204)
	}
	mustCode(t, call(h, "1", "PUT", "/api/progress/solved/c", ``), 413)
	mustCode(t, call(h, "1", "PUT", "/api/progress/answers/c", `{"text":"x","correct":true}`), 413)
	// What is already saved can still be updated, and another user has their own room.
	mustCode(t, call(h, "1", "PUT", "/api/progress/solved/a", `{"minutes":1}`), 204)
	mustCode(t, call(h, "1", "PUT", "/api/progress/answers/a", `{"text":"y","correct":false}`), 204)
	mustCode(t, call(h, "2", "PUT", "/api/progress/solved/c", ``), 204)
}

func TestImportServerWinsAndIsIdempotent(t *testing.T) {
	s, _ := testServer(t)
	h := s.Handler()
	mustCode(t, call(h, "1", "PUT", "/api/progress/solved/helm-01-a", `{"minutes":9,"score":"server"}`), 204)
	mustCode(t, call(h, "1", "PUT", "/api/progress/answers/q-1", `{"text":"server","correct":true}`), 204)
	mustCode(t, call(h, "1", "PUT", "/api/progress/sessions/s1", sessionJSON("s1", 5000)), 204)

	body := `{
	  "solved": {"helm-01-a": {"minutes": 1, "score": "browser"}, "helm-02-b": {"minutes": 4}, "bad id": {}},
	  "sessions": [` + sessionJSON("s1", 7000) + `,` + sessionJSON("s2", 6000) + `,{"id":"x y"}],
	  "answers": {"q-1": {"text": "browser", "correct": false}, "q-2": {"text": "new", "correct": false}}
	}`
	var out struct {
		Skipped  int      `json:"skipped"`
		Progress Snapshot `json:"progress"`
	}
	for range 2 { // sent twice: the answer to the first may have been lost
		rec := call(h, "1", "POST", "/api/progress/import", body)
		mustCode(t, rec, 200)
		if err := json.Unmarshal(rec.Body.Bytes(), &out); err != nil {
			t.Fatal(err)
		}
		if out.Skipped != 2 {
			t.Fatalf("skipped %d, want the bad solved id and the bad session", out.Skipped)
		}
		p := out.Progress
		if *p.Solved["helm-01-a"].Minutes != 9 || *p.Solved["helm-01-a"].Score != "server" || *p.Solved["helm-02-b"].Minutes != 4 || len(p.Solved) != 2 {
			t.Fatalf("solved: %+v", p.Solved)
		}
		if len(p.Sessions) != 2 || p.Sessions[0].ID != "s1" || p.Sessions[0].Ended != 5000 {
			t.Fatalf("sessions (the server's s1 wins): %+v", p.Sessions)
		}
		if p.Answers["q-1"].Text != "server" || p.Answers["q-2"].Text != "new" || len(p.Answers) != 2 {
			t.Fatalf("answers: %+v", p.Answers)
		}
	}
}

func TestImportFillsMissingResult(t *testing.T) {
	s, _ := testServer(t)
	h := s.Handler()
	mustCode(t, call(h, "1", "PUT", "/api/progress/solved/a", ``), 204) // solved on the server without a result
	mustCode(t, call(h, "1", "POST", "/api/progress/import", `{"solved":{"a":{"minutes":3,"score":"1 / 1 correct"}}}`), 200)
	if r := snapshot(t, h, "1").Solved["a"]; r.Minutes == nil || *r.Minutes != 3 || *r.Score != "1 / 1 correct" {
		t.Fatalf("%+v", r)
	}
}

func TestImportRespectsQuotas(t *testing.T) {
	s, _ := testServer(t)
	s.max.solved, s.max.sessions = 2, 2
	h := s.Handler()
	body := `{"solved":{"a":{},"b":{},"c":{}},"sessions":[` + sessionJSON("s1", 1000) + `,` + sessionJSON("s2", 2000) + `,` + sessionJSON("s3", 3000) + `]}`
	rec := call(h, "1", "POST", "/api/progress/import", body)
	mustCode(t, rec, 200)
	snap := snapshot(t, h, "1")
	if len(snap.Solved) != 2 || len(snap.Sessions) != 2 || snap.Sessions[0].ID != "s2" {
		t.Fatalf("%+v", snap)
	}
	if !strings.Contains(rec.Body.String(), `"skipped":1`) {
		t.Fatalf("the solved over the limit should be counted: %s", rec.Body)
	}
}

func TestRowsGoWithTheUser(t *testing.T) {
	s, db := testServer(t)
	h := s.Handler()
	mustCode(t, call(h, "2", "PUT", "/api/progress/solved/a", ``), 204)
	mustCode(t, call(h, "2", "PUT", "/api/progress/answers/a", `{"text":"x","correct":true}`), 204)
	mustCode(t, call(h, "2", "PUT", "/api/progress/sessions/s", sessionJSON("s", 5000)), 204)
	mustCode(t, call(h, "2", "PUT", "/api/progress/attempts/a", `{"at":1,"ok":0,"total":1}`), 204)
	if _, err := db.Exec(context.Background(), "DELETE FROM users WHERE id = 2"); err != nil {
		t.Fatal(err)
	}
	for _, table := range []string{"progress_solved", "progress_answers", "progress_sessions", "progress_attempts"} {
		var n int
		db.QueryRow(context.Background(), "SELECT count(*) FROM "+table).Scan(&n)
		if n != 0 {
			t.Errorf("%s: %d rows left after the user was deleted", table, n)
		}
	}
}
