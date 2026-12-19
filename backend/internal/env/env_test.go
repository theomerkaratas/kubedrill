package env

import (
	"bufio"
	"context"
	"encoding/json"
	"io"
	"net/http"
	"net/http/httptest"
	"os"
	"os/exec"
	"path/filepath"
	"reflect"
	"strings"
	"sync"
	"testing"
	"time"

	"github.com/coder/websocket"
)

// fakeDocker answers the commands the service runs, and remembers them.
type fakeDocker struct {
	mu      sync.Mutex
	calls   [][]string
	running []string
	answer  func(cmd []string) (int, string)
}

func (f *fakeDocker) run(_ context.Context, _ time.Duration, onLine func(string), name string, args ...string) (int, string) {
	cmd := append([]string{name}, args...)
	f.mu.Lock()
	f.calls = append(f.calls, cmd)
	running, answer := f.running, f.answer
	f.mu.Unlock()
	if answer != nil {
		if code, out := answer(cmd); code != -2 {
			if onLine != nil {
				for _, l := range strings.Split(out, "\n") {
					onLine(l)
				}
			}
			return code, out
		}
	}
	if len(cmd) > 1 && cmd[0] == "docker" && cmd[1] == "ps" {
		return 0, strings.Join(running, "\n")
	}
	return 0, ""
}

func (f *fakeDocker) with(prefix ...string) [][]string {
	f.mu.Lock()
	defer f.mu.Unlock()
	var out [][]string
	for _, c := range f.calls {
		if len(c) >= len(prefix) && reflect.DeepEqual(c[:len(prefix)], prefix) {
			out = append(out, c)
		}
	}
	return out
}

type lab struct {
	*Env
	docker  *fakeDocker
	markers string
	root    string
}

// newLab is an Env over temporary directories and a fake Docker.
func newLab(t *testing.T) *lab {
	t.Helper()
	dir := t.TempDir()
	root := filepath.Join(dir, "questions")
	markers := filepath.Join(dir, "markers")
	labDir := filepath.Join(dir, "lab")
	for _, d := range []string{root, markers, labDir} {
		os.MkdirAll(d, 0o755)
	}
	os.WriteFile(filepath.Join(labDir, "VERSION"), []byte("0.14.0\n"), 0o644)
	os.WriteFile(filepath.Join(root, "manifest.json"),
		[]byte(`{"contentVersion":"0.13.0","format":1,"requires":{"lab":"0.13.0","nodeImages":["test"]}}`), 0o644)
	cfg := Defaults("test")
	cfg.Questions, cfg.LabDir, cfg.MarkerDir, cfg.CheckLock = root, labDir, markers, filepath.Join(dir, "lock")
	cfg.APIPollGap = time.Millisecond
	cfg.NamespaceWait, cfg.ForceWait, cfg.SettleGap = 50*time.Millisecond, 50*time.Millisecond, time.Millisecond
	docker := &fakeDocker{}
	ctx, cancel := context.WithCancel(context.Background())
	t.Cleanup(cancel)
	e := New(ctx, cfg, docker.run, func(string) {})
	t.Cleanup(e.Life.Wait)
	return &lab{e, docker, markers, root}
}

func (l *lab) mark(name string) {
	os.WriteFile(filepath.Join(l.markers, name), []byte("cka-control-plane\ncka-worker"), 0o644)
}

func TestBootStopsNodesThatDockerBroughtBack(t *testing.T) {
	l := newLab(t)
	l.mark("kubedrill-stopped")
	l.docker.running = []string{"cka-control-plane", "cka-worker"}
	l.Boot(context.Background())
	if got := l.docker.with("docker", "stop"); !reflect.DeepEqual(got, [][]string{{"docker", "stop", "-t", "30", "cka-control-plane", "cka-worker"}}) {
		t.Fatalf("%q", got)
	}
	if l.Life.State() != "stopped" {
		t.Fatal(l.Life.State(), l.Life.Detail())
	}
}

func TestBootKeepsTheMarkerAsItWas(t *testing.T) {
	l := newLab(t)
	l.mark("kubedrill-stopped")
	l.docker.running = []string{"cka-worker"}
	l.Boot(context.Background())
	data, _ := os.ReadFile(filepath.Join(l.markers, "kubedrill-stopped"))
	if string(data) != "cka-control-plane\ncka-worker" {
		t.Fatalf("%q", data)
	}
}

func TestBootStopsAWarmSpareThatCameBack(t *testing.T) {
	l := newLab(t)
	l.mark("kubedrill-warm")
	l.docker.running = []string{"cka-control-plane"}
	l.Boot(context.Background())
	if len(l.docker.with("docker", "stop")) != 1 {
		t.Fatal(l.docker.calls)
	}
}

func TestBootLeavesNodesThatStayedOff(t *testing.T) {
	l := newLab(t)
	l.mark("kubedrill-stopped")
	l.Boot(context.Background())
	if len(l.docker.with("docker", "stop")) != 0 || l.Life.State() != "stopped" {
		t.Fatal(l.docker.calls, l.Life.State())
	}
}

func TestBootDoesNotStopNodesSomeoneIsWaitingFor(t *testing.T) {
	l := newLab(t)
	l.mark("kubedrill-stopped")
	l.docker.running = []string{"cka-control-plane"}
	l.Life.Acquire("tab")
	l.Boot(context.Background())
	if len(l.docker.with("docker", "stop")) != 0 {
		t.Fatal("the nodes were stopped under a waiting tab")
	}
	l.Life.Wait()
	if len(l.docker.with("docker", "start")) == 0 {
		t.Fatal("the cluster was not started for the waiting tab")
	}
}

func TestBootRefusesQuestionsTheLabCannotRun(t *testing.T) {
	l := newLab(t)
	os.WriteFile(filepath.Join(l.root, "manifest.json"), []byte(`{"contentVersion":"9.0.0","format":2}`), 0o644)
	l.Boot(context.Background())
	if l.Life.State() != "error" || !strings.Contains(l.Life.Detail(), "format 2") || len(l.docker.calls) != 0 {
		t.Fatal(l.Life.State(), l.Life.Detail(), l.docker.calls)
	}
}

func TestBootCreatesTheClusterTheFirstTime(t *testing.T) {
	l := newLab(t)
	l.Boot(context.Background())
	if l.Life.State() != "ready" {
		t.Fatal(l.Life.State(), l.Life.Detail())
	}
	if len(l.docker.with("kind", "create", "cluster", "--name", "cka", "--image", "test")) != 1 {
		t.Fatal(l.docker.calls)
	}
}

func TestResumeWakesTheControlPlaneFirst(t *testing.T) {
	l := newLab(t)
	os.WriteFile(filepath.Join(l.markers, "kubedrill-warm"), []byte("cka-worker\ncka-control-plane"), 0o644)
	if err := l.startCluster(context.Background()); err != nil {
		t.Fatal(err)
	}
	un := l.docker.with("docker", "unpause")
	if len(un) != 2 || un[0][2] != "cka-control-plane" || un[1][2] != "cka-worker" {
		t.Fatalf("%q", un)
	}
	if exists(filepath.Join(l.markers, "kubedrill-warm")) {
		t.Fatal("the warm marker stayed")
	}
}

func TestStopWritesTheMarkerAndStopsEveryContainer(t *testing.T) {
	l := newLab(t)
	l.docker.running = []string{"cka-control-plane", "cka-worker"}
	if err := l.stopCluster(context.Background()); err != nil {
		t.Fatal(err)
	}
	data, _ := os.ReadFile(filepath.Join(l.markers, "kubedrill-stopped"))
	if string(data) != "cka-control-plane\ncka-worker" {
		t.Fatalf("%q", data)
	}
	if got := l.docker.with("docker", "stop"); len(got) != 1 {
		t.Fatal(got)
	}
}

func TestCheckGuardRefusesWhileAChecksRuns(t *testing.T) {
	l := newLab(t)
	release := l.checkGuard()
	if release == nil {
		t.Fatal("no guard")
	}
	if l.checkGuard() != nil {
		t.Fatal("two guards at once")
	}
	release()
	if l.checkGuard() == nil {
		t.Fatal("not released")
	}
}

// --- HTTP

func serve(t *testing.T, l *lab) *httptest.Server {
	s := httptest.NewServer(l.Handler())
	t.Cleanup(s.Close)
	return s
}

func do(t *testing.T, method, url, body string) (int, string, http.Header) {
	t.Helper()
	req, _ := http.NewRequest(method, url, strings.NewReader(body))
	res, err := http.DefaultClient.Do(req)
	if err != nil {
		t.Fatal(err)
	}
	defer res.Body.Close()
	data, _ := io.ReadAll(res.Body)
	return res.StatusCode, string(data), res.Header
}

func addQuestion(l *lab, id, setup string) {
	dir := filepath.Join(l.root, "cka/scenarios/pods", id)
	os.MkdirAll(dir, 0o755)
	os.WriteFile(filepath.Join(dir, "setup.sh"), []byte(setup), 0o644)
	var index []map[string]string
	data, _ := os.ReadFile(filepath.Join(l.root, "index.json"))
	json.Unmarshal(data, &index)
	index = append(index, map[string]string{"id": id, "exam": "cka", "title": "Pods: " + id})
	data, _ = json.Marshal(index)
	os.WriteFile(filepath.Join(l.root, "index.json"), data, 0o644)
}

func TestStatusShape(t *testing.T) {
	l := newLab(t)
	l.Life.SetState("ready", "")
	_, body, _ := do(t, "GET", serve(t, l).URL+"/api/env/status", "")
	var got map[string]any
	json.Unmarshal([]byte(body), &got)
	for _, k := range []string{"state", "detail", "job", "elapsed", "log"} {
		if _, ok := got[k]; !ok {
			t.Errorf("no %q in %s", k, body)
		}
	}
	if got["state"] != "ready" || got["job"] != nil {
		t.Error(body)
	}
}

func TestPrepare(t *testing.T) {
	l := newLab(t)
	l.Life.SetState("ready", "")
	addQuestion(l, "pods-01-ok", "kubectl get pods\n")
	addQuestion(l, "pods-02-bad", "false\n")
	l.docker.answer = func(cmd []string) (int, string) {
		if cmd[0] == "bash" && cmd[2] == runSetup {
			if strings.Contains(cmd[len(cmd)-1], "pods-02-bad") {
				return 3, "it broke"
			}
			return 0, "Waiting for deployment \"x\" rollout\nsecret detail"
		}
		return -2, ""
	}
	s := serve(t, l)

	if code, body, _ := do(t, "POST", s.URL+"/api/env/prepare/nope-01-missing", ""); code != 404 || !strings.Contains(body, "This question has no setup.sh") {
		t.Errorf("unknown: %d %s", code, body)
	}
	code, body, _ := do(t, "POST", s.URL+"/api/env/prepare/pods-01-ok", "")
	if code != 200 || !strings.Contains(body, `"ok":true`) {
		t.Errorf("ok: %d %s", code, body)
	}
	var log []string
	for _, st := range l.Life.Status().Log {
		log = append(log, st.Text)
	}
	joined := strings.Join(log, "\n")
	if !strings.Contains(joined, `Waiting for deployment "x" rollout`) || strings.Contains(joined, "secret detail") {
		t.Errorf("only waiting lines are shown while a setup runs:\n%s", joined)
	}
	if code, body, _ := do(t, "POST", s.URL+"/api/env/prepare/pods-02-bad", ""); code != 200 || !strings.Contains(body, `"ok":false`) || !strings.Contains(body, "it broke") {
		t.Errorf("failing setup: %d %s", code, body)
	}
	if l.Life.State() != "ready" {
		t.Error(l.Life.State())
	}
	l.Life.SetState("starting", "")
	if code, body, _ := do(t, "POST", s.URL+"/api/env/prepare/pods-01-ok", ""); code != 409 || !strings.Contains(body, "busy or not ready") {
		t.Errorf("not ready: %d %s", code, body)
	}
}

func TestPrepareOutputIsTheLast10000Characters(t *testing.T) {
	l := newLab(t)
	l.Life.SetState("ready", "")
	addQuestion(l, "pods-01-ok", "x\n")
	l.docker.answer = func(cmd []string) (int, string) {
		if cmd[0] == "bash" && cmd[2] == runSetup {
			return 0, strings.Repeat("é", 12000) + "END"
		}
		return -2, ""
	}
	_, body, _ := do(t, "POST", serve(t, l).URL+"/api/env/prepare/pods-01-ok", "")
	var got outcome
	json.Unmarshal([]byte(body), &got)
	if len([]rune(got.Output)) != 10000 || !strings.HasSuffix(got.Output, "END") {
		t.Fatalf("%d characters", len([]rune(got.Output)))
	}
}

func TestPrepareParallel(t *testing.T) {
	l := newLab(t)
	l.Life.SetState("ready", "")
	safe := "source /questions/_shared/exam.sh\nfresh_ns demo\n"
	addQuestion(l, "pods-01-a", safe)
	addQuestion(l, "pods-02-b", safe+"kubectl get pods\n")
	addQuestion(l, "pods-03-c", safe+"kubectl get pods\n")
	addQuestion(l, "pods-04-node", "on \"$WORKER\" 'reboot'\n")
	l.docker.answer = func(cmd []string) (int, string) {
		if cmd[0] == "bash" && cmd[2] == runSetup && strings.HasSuffix(cmd[len(cmd)-1], "pods-03-c/setup.sh") {
			return 1, "no"
		}
		return -2, ""
	}
	s := serve(t, l)
	for _, c := range []struct{ name, body string }{
		{"not json", "x"}, {"no ids", `{}`}, {"ids not a list", `{"ids": 5}`}, {"a nested list", `{"ids": [["a"]]}`},
	} {
		if code, body, _ := do(t, "POST", s.URL+"/api/env/prepare-parallel", c.body); code != 400 || !strings.Contains(body, `Expected {\"ids\": [...]}`) && !strings.Contains(body, `Expected {"ids": [...]}`) {
			t.Errorf("%s: %d %s", c.name, code, body)
		}
	}
	code, body, _ := do(t, "POST", s.URL+"/api/env/prepare-parallel", `{"ids":["pods-01-a","pods-04-node","nope-01-x"]}`)
	if code != 200 || strings.TrimSpace(body) != `{"done":[],"ok":true}` {
		t.Errorf("fewer than two safe setups: %d %s", code, body)
	}
	code, body, _ = do(t, "POST", s.URL+"/api/env/prepare-parallel", `{"ids":["pods-01-a","pods-02-b","pods-03-c","pods-01-a","pods-04-node",7,null]}`)
	if code != 200 || strings.TrimSpace(body) != `{"done":["pods-01-a","pods-02-b"],"ok":true}` {
		t.Errorf("batch: %d %s", code, body)
	}
}

func TestUsage(t *testing.T) {
	l := newLab(t)
	s := serve(t, l)
	if code, body, _ := do(t, "GET", s.URL+"/api/env/usage", ""); code != 503 || !strings.Contains(body, "No usage to report") {
		t.Errorf("nothing running: %d %s", code, body)
	}
	l.docker.answer = func(cmd []string) (int, string) {
		if cmd[1] == "stats" {
			return 0, row("250.0%", "10MiB")
		}
		return -2, ""
	}
	code, body, h := do(t, "GET", s.URL+"/api/env/usage", "")
	if code != 200 || h.Get("Cache-Control") != "no-store" || strings.TrimSpace(body) != `{"cpu":2.5,"memory":10485760}` {
		t.Errorf("%d %s %v", code, body, h)
	}
}

func TestLeaseReleaseAndReset(t *testing.T) {
	l := newLab(t)
	l.Life.SetState("ready", "")
	s := serve(t, l)
	if code, body, _ := do(t, "POST", s.URL+"/api/env/lease/tab-1", ""); code != 200 || !strings.Contains(body, `"state":"ready"`) {
		t.Errorf("lease: %d %s", code, body)
	}
	if !l.Life.InUse() {
		t.Error("no lease was taken")
	}
	if code, body, _ := do(t, "POST", s.URL+"/api/env/release/tab-1?discard=1", ""); code != 200 || strings.TrimSpace(body) != `{"ok":true}` {
		t.Errorf("release: %d %s", code, body)
	}
	if l.Life.InUse() {
		t.Error("the lease stayed")
	}
	if code, body, _ := do(t, "POST", s.URL+"/api/env/reset", ""); code != 202 || strings.TrimSpace(body) != `{"ok":true}` {
		t.Errorf("reset: %d %s", code, body)
	}
	l.Life.Wait()
	if l.Life.State() != "ready" {
		t.Errorf("after reset: %s %s", l.Life.State(), l.Life.Detail())
	}
	l.Life.Lock()
	defer l.Life.Unlock()
	if code, body, _ := do(t, "POST", s.URL+"/api/env/reset", ""); code != 409 || !strings.Contains(body, "The environment is busy") {
		t.Errorf("busy reset: %d %s", code, body)
	}
}

func TestEventStream(t *testing.T) {
	l := newLab(t)
	l.Life.SetState("ready", "")
	s := serve(t, l)
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	req, _ := http.NewRequestWithContext(ctx, "GET", s.URL+"/api/env/events", nil)
	res, err := http.DefaultClient.Do(req)
	if err != nil {
		t.Fatal(err)
	}
	defer res.Body.Close()
	if res.Header.Get("Content-Type") != "text/event-stream" || res.Header.Get("X-Accel-Buffering") != "no" || res.Header.Get("Cache-Control") != "no-store" {
		t.Fatal(res.Header)
	}
	// Frames end at a blank line, wherever the reads happen to stop; ": " lines are comments.
	frames := bufio.NewReader(res.Body)
	read := func() string {
		var frame strings.Builder
		for {
			line, err := frames.ReadString('\n')
			if err != nil {
				t.Fatalf("%v (so far %q)", err, frame.String())
			}
			frame.WriteString(line)
			if line == "\n" {
				if strings.HasPrefix(frame.String(), ":") {
					frame.Reset()
					continue
				}
				return frame.String()
			}
		}
	}
	if first := read(); !strings.HasPrefix(first, "data: {") || !strings.HasSuffix(first, "\n\n") || !strings.Contains(first, `"state":"ready"`) {
		t.Fatalf("%q", first)
	}
	l.Life.Step("Starting node cka-worker")
	if next := read(); !strings.Contains(next, "Starting node cka-worker") {
		t.Fatalf("%q", next)
	}
}

// --- Terminal

func dial(t *testing.T, s *httptest.Server) *websocket.Conn {
	t.Helper()
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	c, _, err := websocket.Dial(ctx, "ws"+strings.TrimPrefix(s.URL, "http")+"/ws/terminal", nil)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { c.CloseNow() })
	return c
}

func readUntil(t *testing.T, c *websocket.Conn, want string) string {
	t.Helper()
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	var got strings.Builder
	for !strings.Contains(got.String(), want) {
		kind, data, err := c.Read(ctx)
		if err != nil {
			t.Fatalf("waiting for %q, got %q: %v", want, got.String(), err)
		}
		if kind != websocket.MessageBinary {
			t.Fatalf("output must be binary frames, got %v", kind)
		}
		got.Write(data)
	}
	return got.String()
}

func TestTerminalIsARealTerminal(t *testing.T) {
	l := newLab(t)
	l.Life.SetState("ready", "")
	l.cfg.Terminal = func() *exec.Cmd { return exec.Command("sh", "-c", "stty size; exec cat") }
	c := dial(t, serve(t, l))
	ctx := context.Background()

	readUntil(t, c, "24 80") // the initial size
	c.Write(ctx, websocket.MessageBinary, []byte("hello\n"))
	readUntil(t, c, "hello")
	c.Write(ctx, websocket.MessageText, []byte(`{"type":"resize","cols":100,"rows":30}`))
	c.Write(ctx, websocket.MessageText, []byte(`{"type":"resize","cols":"x"}`)) // ignored
	c.Write(ctx, websocket.MessageText, []byte(`not json`))                     // ignored
}

func TestTerminalResizeReachesTheShell(t *testing.T) {
	l := newLab(t)
	l.Life.SetState("ready", "")
	l.cfg.Terminal = func() *exec.Cmd { return exec.Command("sh", "-c", "read x; stty size; exec cat") }
	c := dial(t, serve(t, l))
	c.Write(context.Background(), websocket.MessageText, []byte(`{"type":"resize","cols":100,"rows":30}`))
	time.Sleep(100 * time.Millisecond)
	c.Write(context.Background(), websocket.MessageBinary, []byte("go\n"))
	readUntil(t, c, "30 100")
}

func TestTerminalEndsWhenTheShellEnds(t *testing.T) {
	l := newLab(t)
	l.Life.SetState("ready", "")
	l.cfg.Terminal = func() *exec.Cmd { return exec.Command("sh", "-c", "echo bye") }
	c := dial(t, serve(t, l))
	readUntil(t, c, "bye")
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	if _, _, err := c.Read(ctx); websocket.CloseStatus(err) != websocket.StatusNormalClosure {
		t.Fatalf("expected a normal close, got %v", err)
	}
}

func TestTerminalKillsTheShellWhenThePageLeaves(t *testing.T) {
	l := newLab(t)
	l.Life.SetState("ready", "")
	pidFile := filepath.Join(t.TempDir(), "pid")
	l.cfg.Terminal = func() *exec.Cmd { return exec.Command("sh", "-c", `echo $$ > "$1"; exec cat`, "sh", pidFile) }
	s := serve(t, l)
	c := dial(t, s)
	var data []byte
	for deadline := time.Now().Add(5 * time.Second); len(strings.TrimSpace(string(data))) == 0; data, _ = os.ReadFile(pidFile) {
		if time.Now().After(deadline) {
			t.Fatal("the shell never started")
		}
		time.Sleep(10 * time.Millisecond)
	}
	if l.terminals.Load() != 1 {
		t.Fatalf("%d terminals", l.terminals.Load())
	}
	c.CloseNow()
	deadline := time.Now().Add(5 * time.Second)
	for l.terminals.Load() != 0 {
		if time.Now().After(deadline) {
			t.Fatal("the terminal was never released")
		}
		time.Sleep(10 * time.Millisecond)
	}
	if out, _ := exec.Command("kill", "-0", strings.TrimSpace(string(data))).CombinedOutput(); !strings.Contains(string(out), "No such process") && !strings.Contains(string(out), "no such process") {
		t.Fatalf("the shell is still alive: %q", out)
	}
}

func expectClose(t *testing.T, c *websocket.Conn, code websocket.StatusCode) {
	t.Helper()
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	_, _, err := c.Read(ctx)
	if websocket.CloseStatus(err) != code {
		t.Fatalf("close status %v, want %v (%v)", websocket.CloseStatus(err), code, err)
	}
}

func TestTerminalLimit(t *testing.T) {
	l := newLab(t)
	l.Life.SetState("ready", "")
	l.cfg.MaxTerminals = 2
	started := 0
	var mu sync.Mutex
	l.cfg.Terminal = func() *exec.Cmd {
		mu.Lock()
		started++
		mu.Unlock()
		return exec.Command("cat")
	}
	s := serve(t, l)
	a, b := dial(t, s), dial(t, s)
	for _, c := range []*websocket.Conn{a, b} {
		c.Write(context.Background(), websocket.MessageBinary, []byte("x\n"))
		readUntil(t, c, "x")
	}
	third := dial(t, s)
	expectClose(t, third, websocket.StatusTryAgainLater)
	if started != 2 || l.terminals.Load() != 2 {
		t.Fatalf("started %d, counted %d", started, l.terminals.Load())
	}
	a.CloseNow()
	for l.terminals.Load() != 1 {
		time.Sleep(10 * time.Millisecond)
	}
	d := dial(t, s)
	d.Write(context.Background(), websocket.MessageBinary, []byte("y\n"))
	readUntil(t, d, "y")
}

func TestTerminalNotReadyDoesNotCount(t *testing.T) {
	l := newLab(t)
	l.Life.SetState("starting", "")
	l.cfg.Terminal = func() *exec.Cmd { t.Error("a shell was started"); return exec.Command("cat") }
	expectClose(t, dial(t, serve(t, l)), websocket.StatusNormalClosure)
	if l.terminals.Load() != 0 {
		t.Fatal(l.terminals.Load())
	}
}

// --- Exec

func TestExec(t *testing.T) {
	ctx := context.Background()
	code, out := Exec(ctx, 10*time.Second, nil, "sh", "-c", "echo out; echo err >&2; exit 3")
	if code != 3 || out != "out\nerr\n" {
		t.Errorf("%d %q", code, out)
	}
	var lines []string
	Exec(ctx, 10*time.Second, func(l string) { lines = append(lines, l) }, "sh", "-c", "echo ' one '; printf two")
	if !reflect.DeepEqual(lines, []string{"one", "two"}) {
		t.Errorf("%q", lines)
	}
	if code, out := Exec(ctx, 10*time.Second, nil, "sh", "-c", `printf 'a\377b'`); code != 0 || out != "a\uFFFDb" {
		t.Errorf("invalid bytes: %d %q", code, out)
	}
	if code, _ := Exec(ctx, 10*time.Second, nil, "definitely-not-a-command"); code != NotStarted {
		t.Errorf("missing command: %d", code)
	}
	if code, out := Exec(ctx, 10*time.Second, nil, "cat"); code != 0 || out != "" {
		t.Errorf("stdin is /dev/null: %d %q", code, out)
	}
}

func TestExecTimeoutKillsTheWholeGroup(t *testing.T) {
	marker := filepath.Join(t.TempDir(), "survivor with spaces")
	started := time.Now()
	code, out := Exec(context.Background(), 500*time.Millisecond, nil, "sh", "-c", `(sleep 2; touch "$1") & sleep 30`, "sh", marker)
	if code != 124 || !strings.HasPrefix(out, "timed out after") {
		t.Fatalf("%d %q", code, out)
	}
	if time.Since(started) > 4*time.Second {
		t.Fatalf("took %v", time.Since(started))
	}
	time.Sleep(2500 * time.Millisecond)
	if exists(marker) {
		t.Fatal("a child survived the timeout")
	}
}

func TestExecTimeoutKillsWhatOutlivesTheShell(t *testing.T) {
	marker := filepath.Join(t.TempDir(), "survivor with spaces")
	code, _ := Exec(context.Background(), 500*time.Millisecond, nil, "sh", "-c", `(sleep 2; touch "$1") & echo started`, "sh", marker)
	if code != 124 {
		t.Fatalf("code %d", code)
	}
	time.Sleep(2500 * time.Millisecond)
	if exists(marker) {
		t.Fatal("a child survived the timeout")
	}
}

func TestResizeNumbersAreWholeIntegers(t *testing.T) {
	for in, ok := range map[string]bool{"100": true, " 100 ": true, "100px": false, "": false, "1e2": false, "-1": false, "70000": false} {
		got := resizeNumber(in)
		if got != ok {
			t.Errorf("%q: %v", in, got)
		}
	}
}

// A shell that never reads its input: a paste fills the pty and the write to it blocks. Leaving the
// page must still end the shell and give the slot back.
func TestTerminalIsReleasedWhileInputIsStuck(t *testing.T) {
	l := newLab(t)
	l.Life.SetState("ready", "")
	pidFile := filepath.Join(t.TempDir(), "pid")
	l.cfg.Terminal = func() *exec.Cmd { return exec.Command("sh", "-c", `echo $$ > "$1"; exec sleep 60`, "sh", pidFile) }
	s := serve(t, l)
	c := dial(t, s)
	ctx := context.Background()
	chunk := []byte(strings.Repeat("x", 16384))
	for i := 0; i < 8; i++ { // far more than the pty takes
		if err := c.Write(ctx, websocket.MessageBinary, chunk); err != nil {
			break
		}
	}
	time.Sleep(300 * time.Millisecond) // the writer is blocked by now
	c.CloseNow()
	deadline := time.Now().Add(5 * time.Second)
	for l.terminals.Load() != 0 {
		if time.Now().After(deadline) {
			t.Fatal("the terminal slot was never released")
		}
		time.Sleep(10 * time.Millisecond)
	}
}

// The fast path through the real wiring: a setup that finished leaves its scenario cleaned and the cluster
// alone, one that failed makes the next leave replace the cluster.
func TestLeavingAScenarioCleansItOrReplacesTheCluster(t *testing.T) {
	for _, tc := range []struct {
		name       string
		exit       int
		replaced   bool
		namespaces int
	}{{"setup finished", 0, false, 1}, {"setup failed", 3, true, 0}} {
		t.Run(tc.name, func(t *testing.T) {
			l := newLab(t)
			l.Life.SetState("ready", "")
			addQuestion(l, "pods-01-run", "fresh_ns demo\n")
			l.cluster("namespace demo\n", object{kind: "Namespace", name: "demo", owner: "pods-01-run"})
			cluster := l.docker.answer
			l.docker.answer = func(cmd []string) (int, string) {
				if cmd[0] == "bash" && cmd[2] == runSetup {
					return tc.exit, ""
				}
				return cluster(cmd)
			}
			l.Life.Acquire("tab")
			if _, found, busy, err := l.Prepare(context.Background(), "pods-01-run"); !found || busy || err != nil {
				t.Fatalf("found=%v busy=%v err=%v", found, busy, err)
			}
			l.Life.Release("tab", true, true)
			l.Life.Wait()
			if got := len(l.docker.with("kind", "delete")) > 0; got != tc.replaced {
				t.Fatalf("cluster replaced: %v, want %v (%q)", got, tc.replaced, l.docker.calls)
			}
			deleted := l.docker.with("docker", "exec", "cka-control-plane", "kubectl", "--kubeconfig=/etc/kubernetes/admin.conf", "delete", "namespace")
			if len(deleted) != tc.namespaces {
				t.Fatalf("%d namespace deletes, want %d: %q", len(deleted), tc.namespaces, l.docker.calls)
			}
		})
	}
}

// Only a deletion that happened lets the lifecycle forget what ran on the cluster.
func TestCreatingTheClusterForgetsWhatRanOnlyIfTheOldOneIsGone(t *testing.T) {
	for _, tc := range []struct {
		name         string
		deleteExit   int
		createExit   int
		wantTracking bool
	}{{"deleted and created", 0, 0, false}, {"deleted, creating failed", 0, 1, false}, {"not deleted", 1, 1, true}} {
		t.Run(tc.name, func(t *testing.T) {
			l := newLab(t)
			l.Life.SetState("ready", "")
			l.Life.Lock()
			l.Life.noteUsedLocked("pods-01-run", true)
			l.Life.Unlock()
			l.docker.answer = func(cmd []string) (int, string) {
				if cmd[0] == "kind" && cmd[1] == "delete" {
					return tc.deleteExit, "kind delete output"
				}
				if cmd[0] == "kind" && cmd[1] == "create" {
					return tc.createExit, "kind create output"
				}
				return -2, ""
			}
			l.createCluster(context.Background(), "starting")
			l.Life.mu.Lock()
			tracking := len(l.Life.used) > 0
			l.Life.mu.Unlock()
			if tracking != tc.wantTracking {
				t.Fatalf("tracking %v, want %v", tracking, tc.wantTracking)
			}
			if tc.deleteExit != 0 {
				var seen bool
				for _, text := range statusTexts(l.Life) {
					seen = seen || strings.Contains(text, "Could not delete the old cluster")
				}
				if !seen {
					t.Fatal("the failed deletion is not reported")
				}
			}
		})
	}
}

func statusTexts(l *Lifecycle) []string {
	var out []string
	for _, s := range l.Status().Log {
		out = append(out, s.Text)
	}
	return out
}
