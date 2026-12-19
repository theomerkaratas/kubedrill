package checker

import (
	"encoding/json"
	"net/http/httptest"
	"os"
	"path/filepath"
	"reflect"
	"strings"
	"sync"
	"syscall"
	"testing"
	"time"
)

func TestParse(t *testing.T) {
	out := "noise\nPASS: a\nWHY: " + strings.Repeat("é", 400) + "\nFAIL: b\nKIND:  constraint \nWHY: found 3\nPASS:no space\nPASS: c\r\nPASS: d\rFAIL: e"
	got := Parse(out)
	want := []Check{
		{OK: true, Message: "a", Why: strings.Repeat("é", 300)},
		{OK: false, Message: "b", Why: "found 3", Kind: "constraint"},
		{OK: true, Message: "c"},
		{OK: true, Message: "d"},
		{OK: false, Message: "e"},
	}
	if !reflect.DeepEqual(got, want) {
		t.Fatalf("got %+v\nwant %+v", got, want)
	}
	if got := Parse("WHY: orphan\nKIND: x"); len(got) != 0 {
		t.Fatalf("a WHY before any check was kept: %+v", got)
	}
}

// fixture runs script (a check.sh body) with a lib that defines pass and fail.
func fixture(t *testing.T, body string, timeout time.Duration) Result {
	t.Helper()
	dir := t.TempDir()
	lib := filepath.Join(dir, "lib.sh")
	script := filepath.Join(dir, "check.sh")
	os.WriteFile(lib, []byte("pass() { echo \"PASS: $*\"; }\nfail() { echo \"FAIL: $*\"; }\n"), 0o644)
	os.WriteFile(script, []byte(body), 0o644)
	return RunWith(script, filepath.Join(dir, "lock"), lib, timeout)
}

func TestRun(t *testing.T) {
	t.Run("all pass", func(t *testing.T) {
		r := fixture(t, "pass one\npass two\n", 10*time.Second)
		if !r.Passed || len(r.Checks) != 2 || r.Error != "" {
			t.Fatalf("%+v", r)
		}
	})
	t.Run("one fails", func(t *testing.T) {
		r := fixture(t, "pass one\nfail two\necho 'WHY: nope'\n", 10*time.Second)
		if r.Passed || len(r.Checks) != 2 || r.Checks[1].Why != "nope" {
			t.Fatalf("%+v", r)
		}
	})
	t.Run("non-zero exit fails even if every line passed", func(t *testing.T) {
		if r := fixture(t, "pass one\nexit 3\n", 10*time.Second); r.Passed || len(r.Checks) != 1 {
			t.Fatalf("%+v", r)
		}
	})
	t.Run("stderr is read too", func(t *testing.T) {
		if r := fixture(t, "echo 'PASS: from stderr' >&2\n", 10*time.Second); !r.Passed {
			t.Fatalf("%+v", r)
		}
	})
	t.Run("no checks reports the output's tail", func(t *testing.T) {
		r := fixture(t, "echo "+strings.Repeat("x", 5000)+"\necho boom\n", 10*time.Second)
		if r.Passed || len(r.Checks) != 0 || !strings.HasSuffix(r.Error, "boom\n") || len(r.Error) != 4000 {
			t.Fatalf("passed=%v checks=%d error length %d", r.Passed, len(r.Checks), len(r.Error))
		}
		if r := fixture(t, "true\n", 10*time.Second); r.Error != "check.sh reported no checks" {
			t.Fatalf("%+v", r)
		}
	})
	t.Run("a script that stdin-reads gets no input", func(t *testing.T) {
		if r := fixture(t, "cat; pass done\n", 10*time.Second); !r.Passed {
			t.Fatalf("%+v", r)
		}
	})
}

func TestTimeoutKillsTheWholeGroup(t *testing.T) {
	marker := filepath.Join(t.TempDir(), "survivor")
	started := time.Now()
	r := fixture(t, "(sleep 2; touch "+marker+") &\nsleep 30\n", 500*time.Millisecond)
	if r.Passed || !strings.HasPrefix(r.Error, "check.sh timed out after") {
		t.Fatalf("%+v", r)
	}
	if took := time.Since(started); took > 4*time.Second {
		t.Fatalf("took %v to give up", took)
	}
	time.Sleep(2500 * time.Millisecond)
	if _, err := os.Stat(marker); err == nil {
		t.Fatal("a background process of the check survived the timeout")
	}
}

func TestLock(t *testing.T) {
	dir := t.TempDir()
	lockPath := filepath.Join(dir, "lock")
	lib := filepath.Join(dir, "lib.sh")
	script := filepath.Join(dir, "check.sh")
	os.WriteFile(lib, []byte("pass() { echo \"PASS: $*\"; }\n"), 0o644)
	os.WriteFile(script, []byte("sleep 0.3; pass ok\n"), 0o644)

	// Checks share the lock: they run side by side.
	var wg sync.WaitGroup
	results := make([]Result, 4)
	for i := range results {
		wg.Add(1)
		go func() { defer wg.Done(); results[i] = RunWith(script, lockPath, lib, 10*time.Second) }()
	}
	wg.Wait()
	for _, r := range results {
		if !r.Passed {
			t.Fatalf("%+v", r)
		}
	}

	// The env service holds it exclusively while it stops the cluster: a check refuses at once.
	f, _ := os.OpenFile(lockPath, os.O_RDWR, 0)
	defer f.Close()
	if err := syscall.Flock(int(f.Fd()), syscall.LOCK_EX|syscall.LOCK_NB); err != nil {
		t.Fatal(err)
	}
	started := time.Now()
	r := RunWith(script, lockPath, lib, 10*time.Second)
	if r.Passed || r.Error != "The cluster is stopping. Try again in a moment." || time.Since(started) > 200*time.Millisecond {
		t.Fatalf("%+v after %v", r, time.Since(started))
	}
	syscall.Flock(int(f.Fd()), syscall.LOCK_UN)
	if r := RunWith(script, lockPath, lib, 10*time.Second); !r.Passed {
		t.Fatalf("after the lock was released: %+v", r)
	}
}

func TestHTTP(t *testing.T) {
	root := t.TempDir()
	os.WriteFile(filepath.Join(root, "index.json"), []byte(`[{"id":"pods-01-run","exam":"cka"}]`), 0o644)
	h := Handler(root)
	for _, c := range []struct {
		method, path string
		status       int
	}{
		{"POST", "/api/check/nope-01-missing", 404},
		{"POST", "/api/check/pods-01-run", 404}, // indexed, but has no check.sh
		{"POST", "/api/check/..%2f..%2fetc", 404},
		{"GET", "/api/check/pods-01-run", 405},
	} {
		rec := httptest.NewRecorder()
		h.ServeHTTP(rec, httptest.NewRequest(c.method, c.path, nil))
		if rec.Code != c.status {
			t.Errorf("%s %s: %d, want %d", c.method, c.path, rec.Code, c.status)
		}
		if c.status == 404 {
			var body Result
			if json.Unmarshal(rec.Body.Bytes(), &body) != nil || body.Passed || body.Error != "This question has no check.sh" || body.Checks == nil {
				t.Errorf("%s: body %q", c.path, rec.Body)
			}
			if !strings.Contains(rec.Body.String(), `"checks":[]`) {
				t.Errorf("checks must be [] not null: %s", rec.Body)
			}
		}
	}
}

// The script ends at once; something it started keeps the output open past the deadline.
func TestTimeoutKillsWhatOutlivesTheScript(t *testing.T) {
	marker := filepath.Join(t.TempDir(), "survivor")
	r := fixture(t, "(sleep 2; touch "+marker+") &\n", 500*time.Millisecond)
	if r.Passed || !strings.HasPrefix(r.Error, "check.sh timed out after") {
		t.Fatalf("%+v", r)
	}
	time.Sleep(2500 * time.Millisecond)
	if _, err := os.Stat(marker); err == nil {
		t.Fatal("a background process of the check survived the timeout")
	}
}

func TestParseEdgeCases(t *testing.T) {
	for _, c := range []struct {
		name, out string
		want      []Check
	}{
		{"WHY without FAIL attaches to the last PASS", "PASS: a\nWHY: extra", []Check{{OK: true, Message: "a", Why: "extra"}}},
		{"a later WHY replaces the earlier one", "FAIL: a\nWHY: one\nWHY: two", []Check{{Message: "a", Why: "two"}}},
		{"KIND constraint", "FAIL: a\nKIND: constraint", []Check{{Message: "a", Kind: "constraint"}}},
		{"KIND is trimmed but not validated", "FAIL: a\nKIND:   other  ", []Check{{Message: "a", Kind: "other"}}},
		{"KIND and WHY belong to their own check", "FAIL: a\nKIND: constraint\nPASS: b\nWHY: w", []Check{{Message: "a", Kind: "constraint"}, {OK: true, Message: "b", Why: "w"}}},
		{"indented or lowercase markers are noise", " PASS: a\npass: b\nFAIL:c\nWHY:x", []Check{}},
		{"empty message", "PASS: \nFAIL: ", []Check{{OK: true}, {}}},
		{"empty output", "", []Check{}},
	} {
		t.Run(c.name, func(t *testing.T) {
			if got := Parse(c.out); !reflect.DeepEqual(got, c.want) {
				t.Fatalf("got %+v\nwant %+v", got, c.want)
			}
		})
	}
}

func TestRunPartialCredit(t *testing.T) {
	r := fixture(t, "pass a\nfail b\npass c\nfail d\necho 'KIND: constraint'\necho 'WHY: 2 found'\n", 10*time.Second)
	if r.Passed || r.Error != "" || len(r.Checks) != 4 {
		t.Fatalf("%+v", r)
	}
	ok := 0
	for _, c := range r.Checks {
		if c.OK {
			ok++
		}
	}
	if ok != 2 {
		t.Fatalf("%d of 4 passed, want 2: %+v", ok, r.Checks)
	}
	if last := r.Checks[3]; last.Kind != "constraint" || last.Why != "2 found" {
		t.Fatalf("%+v", last)
	}
}

func TestRunLimitsLongOutput(t *testing.T) {
	t.Run("a long WHY is cut to 300 characters", func(t *testing.T) {
		r := fixture(t, "fail a\necho 'WHY: '"+strings.Repeat("y", 5000)+"\n", 10*time.Second)
		if len(r.Checks) != 1 || len(r.Checks[0].Why) != 300 {
			t.Fatalf("%+v", r)
		}
	})
	t.Run("lots of checks all come through", func(t *testing.T) {
		r := fixture(t, "for i in $(seq 1 500); do pass \"check $i\"; done\n", 10*time.Second)
		if !r.Passed || len(r.Checks) != 500 {
			t.Fatalf("passed=%v checks=%d", r.Passed, len(r.Checks))
		}
	})
	t.Run("output with no checks keeps the tail, not the head", func(t *testing.T) {
		r := fixture(t, "echo HEAD\nfor i in $(seq 1 2000); do echo line-$i; done\n", 10*time.Second)
		if strings.Contains(r.Error, "HEAD") || !strings.Contains(r.Error, "line-2000") || len(r.Error) > 4000 {
			t.Fatalf("error length %d", len(r.Error))
		}
	})
	t.Run("invalid UTF-8 is replaced", func(t *testing.T) {
		r := fixture(t, "printf 'PASS: caf\\xe9\\n'\n", 10*time.Second)
		if len(r.Checks) != 1 || r.Checks[0].Message != "caf\uFFFD" {
			t.Fatalf("%+v", r)
		}
	})
}

func TestRunReportsScriptProblems(t *testing.T) {
	dir := t.TempDir()
	lib := filepath.Join(dir, "lib.sh")
	os.WriteFile(lib, []byte("pass() { echo \"PASS: $*\"; }\n"), 0o644)
	t.Run("the lock file cannot be opened", func(t *testing.T) {
		r := RunWith(filepath.Join(dir, "x.sh"), filepath.Join(dir, "no-such-dir", "lock"), lib, time.Second)
		if r.Passed || !strings.HasPrefix(r.Error, "could not open the check lock") || r.Checks == nil {
			t.Fatalf("%+v", r)
		}
	})
	t.Run("a missing script is reported as output, not a pass", func(t *testing.T) {
		r := RunWith(filepath.Join(dir, "missing.sh"), filepath.Join(dir, "lock"), lib, 10*time.Second)
		if r.Passed || r.Error == "" {
			t.Fatalf("%+v", r)
		}
	})
	t.Run("a syntax error is reported", func(t *testing.T) {
		r := fixture(t, "if then\n", 10*time.Second)
		if r.Passed || r.Error == "" {
			t.Fatalf("%+v", r)
		}
	})
}

func TestTimeoutMessage(t *testing.T) {
	r := fixture(t, "sleep 30\n", 1*time.Second)
	if r.Passed || r.Error != "check.sh timed out after 1s" || r.Checks == nil || len(r.Checks) != 0 {
		t.Fatalf("%+v", r)
	}
	// Checks printed before the deadline are not reported as a result.
	r = fixture(t, "pass early\nsleep 30\n", 1*time.Second)
	if r.Passed || len(r.Checks) != 0 || !strings.HasPrefix(r.Error, "check.sh timed out") {
		t.Fatalf("%+v", r)
	}
}

func TestHTTPUnknownIDs(t *testing.T) {
	root := t.TempDir()
	os.WriteFile(filepath.Join(root, "index.json"), []byte(`[{"id":"pods-01-run","exam":"cka"},{"id":"evil-01-x","exam":"../x"},{"id":"odd","exam":"cka"}]`), 0o644)
	h := Handler(root)
	for _, id := range []string{"odd", "evil-01-x", "-01-x", "pods-01-run%00", "pods-01-run%20", "PODS-01-RUN", "pods-x-run", "a%2Fb", "%2e%2e"} {
		rec := httptest.NewRecorder()
		h.ServeHTTP(rec, httptest.NewRequest("POST", "/api/check/"+id, nil))
		if rec.Code != 404 && rec.Code != 301 {
			t.Errorf("id %q: status %d", id, rec.Code)
		}
		if rec.Code == 404 && !strings.Contains(rec.Body.String(), "no check.sh") {
			t.Errorf("id %q: %s", id, rec.Body)
		}
	}
}
