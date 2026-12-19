package env

import (
	"os"
	"slices"
	"strings"
	"sync"
	"syscall"
	"testing"
)

func TestParseSize(t *testing.T) {
	for in, want := range map[string]int64{"1.31GB": 1_310_000_000, "0B": 0, "512kB": 512_000, "3.5MB (40%)": 3_500_000, "": 0, "n/a": 0} {
		if got := parseSize(in); got != want {
			t.Errorf("%q: %d, want %d", in, got, want)
		}
	}
}

func TestSummarizeDf(t *testing.T) {
	out := `{"Type":"Images","TotalCount":"3","Active":"1","Size":"1.4GB","Reclaimable":"90MB (6%)"}
{"Type":"Containers","TotalCount":"2","Active":"2","Size":"10MB","Reclaimable":"0B (0%)"}
{"Type":"Local Volumes","TotalCount":"4","Active":"4","Size":"600MB","Reclaimable":"0B (0%)"}
{"Type":"Build Cache","TotalCount":"0","Active":"0","Size":"0B","Reclaimable":"0B"}
warning`
	d := summarizeDf(out)
	if d == nil || d.Images != 1_400_000_000 || d.Volumes != 600_000_000 || d.Total != 2_010_000_000 {
		t.Errorf("%+v", d)
	}
	if summarizeDf("") != nil || summarizeDf("Error response from daemon") != nil {
		t.Error("nothing to report is nil")
	}
}

// nested is a fake nested Docker with containers and images, which `rm` and `rmi` really remove.
type nested struct {
	mu         sync.Mutex
	containers map[string]string // id -> kind cluster label ("" for a plain container)
	images     map[string]string // image id -> reference
	inUse      map[string]bool   // image ids a container uses: rmi refuses them
	calls      [][]string
	dfFails    bool
}

func newNested() *nested {
	return &nested{
		containers: map[string]string{"aaaaaaaaaaaa": "cka", "bbbbbbbbbbbb": "", "cccccccccccc": "cka"},
		images: map[string]string{"n0de00000000": "kindest/node:v1.35.0", "0ther0000000": "busybox:1.36",
			"d4ng11111111": "<none>:<none>", "a11a50000000": "kindest/node:latest"},
		inUse: map[string]bool{},
	}
}

func (n *nested) answer(cmd []string) (int, string) {
	n.mu.Lock()
	defer n.mu.Unlock()
	n.calls = append(n.calls, cmd)
	if cmd[0] != "docker" {
		return -2, ""
	}
	switch strings.Join(cmd[1:3], " ") {
	case "system df":
		if n.dfFails {
			return 1, "Cannot connect to the Docker daemon"
		}
		return 0, `{"Type":"Images","Size":"1.4GB"}` + "\n" + `{"Type":"Containers","Size":"10MB"}`
	case "ps -a":
		var out []string
		for id, label := range n.containers {
			out = append(out, id+"|"+label)
		}
		return 0, strings.Join(out, "\n")
	case "image ls":
		var out []string
		for id, ref := range n.images {
			out = append(out, id+"|"+ref)
		}
		return 0, strings.Join(out, "\n")
	case "rm -v":
		for _, id := range cmd[3:] {
			delete(n.containers, id)
		}
		return 0, strings.Join(cmd[3:], "\n")
	default:
		if cmd[1] == "rmi" {
			code := 0
			for _, ref := range cmd[2:] {
				for id, r := range n.images {
					if r == ref || id == ref {
						if n.inUse[id] {
							code = 1
							continue
						}
						delete(n.images, id)
					}
				}
			}
			return code, ""
		}
	}
	return 0, ""
}

func (n *nested) with(verb string) [][]string {
	n.mu.Lock()
	defer n.mu.Unlock()
	var out [][]string
	for _, c := range n.calls {
		if len(c) > 1 && c[1] == verb {
			out = append(out, c)
		}
	}
	return out
}

func nestedLab(t *testing.T) (*lab, *nested) {
	l := newLab(t)
	l.cfg.NodeImage = "kindest/node:v1.35.0"
	n := newNested()
	l.docker.answer = n.answer
	return l, n
}

func TestDiskShowsSizeAndWhatCleanupWouldRemove(t *testing.T) {
	l, _ := nestedLab(t)
	code, body, _ := do(t, "GET", serve(t, l).URL+"/api/env/disk", "")
	for _, want := range []string{`"total":1410000000`, `"unusedImages":3`, `"stoppedContainers":1`} {
		if code != 200 || !strings.Contains(body, want) {
			t.Errorf("%s: %d %s", want, code, body)
		}
	}
	// Not counted: the node image. Counted: busybox, the dangling layer and an older node image.
}

func TestDiskWithoutDocker(t *testing.T) {
	l, n := nestedLab(t)
	n.dfFails = true
	if code, _, _ := do(t, "GET", serve(t, l).URL+"/api/env/disk", ""); code != 503 {
		t.Errorf("%d", code)
	}
}

func TestCleanupKeepsTheClusterAndTheNodeImage(t *testing.T) {
	l, n := nestedLab(t)
	l.Life.SetState("ready", "")
	n.inUse["a11a50000000"] = true // an older node image which a container uses: Docker itself refuses it
	code, body, _ := do(t, "POST", serve(t, l).URL+"/api/env/cleanup", "")
	if code != 200 || !strings.Contains(body, `"ok":true`) || !strings.Contains(body, `"removedContainers":1`) {
		t.Fatalf("%d %s", code, body)
	}
	if !slices.Equal(sortedKeys(n.containers), []string{"aaaaaaaaaaaa", "cccccccccccc"}) {
		t.Errorf("nodes must stay, the plain stopped container goes: %v", n.containers)
	}
	if _, ok := n.images["n0de00000000"]; !ok {
		t.Error("the node image was removed")
	}
	if _, ok := n.images["0ther0000000"]; ok {
		t.Error("an unused image stayed")
	}
	if _, ok := n.images["d4ng11111111"]; ok {
		t.Error("a dangling image stayed")
	}
	for _, c := range n.calls {
		if slices.Contains(c, "-f") && c[1] != "image" || slices.Contains(c, "--force") || c[1] == "system" && c[2] == "prune" {
			t.Errorf("forced or broad removal: %v", c)
		}
		if c[1] == "rmi" && (slices.Contains(c, "kindest/node:v1.35.0") || slices.Contains(c, "n0de00000000")) {
			t.Errorf("the node image was asked to be removed: %v", c)
		}
	}
}

func sortedKeys(m map[string]string) []string {
	var keys []string
	for k := range m {
		keys = append(keys, k)
	}
	slices.Sort(keys)
	return keys
}

func TestCleanupRefusesWhileBusy(t *testing.T) {
	l, n := nestedLab(t)
	l.Life.SetState("ready", "")
	s := serve(t, l)

	l.Life.Lock() // a setup, a reset or an exam's setup holds it
	code, body, _ := do(t, "POST", s.URL+"/api/env/cleanup", "")
	l.Life.Unlock()
	if code != 409 || !strings.Contains(body, "in progress") {
		t.Errorf("setup in progress: %d %s", code, body)
	}

	f, err := os.OpenFile(l.cfg.CheckLock, os.O_RDWR|os.O_CREATE, 0o666) // an answer is being checked
	if err != nil {
		t.Fatal(err)
	}
	defer f.Close()
	syscall.Flock(int(f.Fd()), syscall.LOCK_EX)
	code, _, _ = do(t, "POST", s.URL+"/api/env/cleanup", "")
	syscall.Flock(int(f.Fd()), syscall.LOCK_UN)
	if code != 409 {
		t.Errorf("check in progress: %d", code)
	}
	if len(n.with("rm"))+len(n.with("rmi")) != 0 || l.Life.Locked() {
		t.Errorf("something was touched, or the lock was kept: %v", n.calls)
	}
	// And it works again afterwards.
	if code, _, _ = do(t, "POST", s.URL+"/api/env/cleanup", ""); code != 200 {
		t.Errorf("after: %d", code)
	}
}
