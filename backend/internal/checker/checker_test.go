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
