package env

import (
	"context"
	"encoding/json"
	"os"
	"path/filepath"
	"strings"
	"testing"
)

func TestParseNodes(t *testing.T) {
	for in, want := range map[string]int{"": 2, "2": 2, "1": 1, " 1\n": 1} {
		if got, err := ParseNodes(in); err != nil || got != want {
			t.Errorf("ParseNodes(%q) = %d, %v", in, got, err)
		}
	}
	for _, in := range []string{"0", "3", "one", "-1"} {
		if _, err := ParseNodes(in); err == nil {
			t.Errorf("ParseNodes(%q) was accepted", in)
		}
	}
}

// singleNodeLab is newLab with LAB_NODES=1.
func singleNodeLab(t *testing.T) *lab {
	l := newLab(t)
	l.cfg.Nodes = 1
	l.Life.nodes = 1
	return l
}

func markNeedsWorker(t *testing.T, l *lab, id string) {
	t.Helper()
	var index []map[string]any
	data, _ := os.ReadFile(filepath.Join(l.root, "index.json"))
	json.Unmarshal(data, &index)
	for _, q := range index {
		if q["id"] == id {
			q["needs"] = []string{"worker"}
		}
	}
	data, _ = json.Marshal(index)
	os.WriteFile(filepath.Join(l.root, "index.json"), data, 0o644)
}

func TestSingleNodeLabCreatesOneNodeAndSaysSo(t *testing.T) {
	l := singleNodeLab(t)
	l.Boot(context.Background())
	create := l.docker.with("kind", "create", "cluster")
	if len(create) != 1 || !strings.HasSuffix(strings.Join(create[0], " "), "kind-single.yaml --wait 180s") {
		t.Fatal(create)
	}
	if got, _ := os.ReadFile(l.nodesMarker()); string(got) != "1" {
		t.Errorf("nodes marker %q", got)
	}
	if s := l.Life.Status(); s.Nodes != 1 {
		t.Errorf("status nodes %d", s.Nodes)
	}
	// The default lab is the full one.
	full := newLab(t)
	full.Boot(context.Background())
	if c := full.docker.with("kind", "create", "cluster"); len(c) != 1 || !strings.HasSuffix(strings.Join(c[0], " "), "kind.yaml --wait 180s") {
		t.Fatal(c)
	}
	if s := full.Life.Status(); s.Nodes != 2 {
		t.Errorf("status nodes %d", s.Nodes)
	}
}

func TestChangingLabNodesReplacesTheCluster(t *testing.T) {
	l := singleNodeLab(t)
	// A cluster of the full lab (no marker: it was made before there was one) is in the volume.
	l.docker.answer = func(cmd []string) (int, string) {
		if len(cmd) > 2 && cmd[0] == "kind" && cmd[1] == "get" {
			return 0, "cka\n"
		}
		return -2, ""
	}
	l.Boot(context.Background())
	if len(l.docker.with("kind", "create", "cluster")) != 1 || l.Life.State() != "ready" {
		t.Fatal(l.Life.State(), l.docker.calls)
	}
	// The same cluster again: kept.
	l2 := singleNodeLab(t)
	os.WriteFile(l2.nodesMarker(), []byte("1"), 0o644)
	l2.docker.answer = l.docker.answer
	l2.Boot(context.Background())
	if len(l2.docker.with("kind", "create", "cluster")) != 0 {
		t.Fatal("a cluster with the right nodes was replaced")
	}
}

func TestSingleNodeLabDoesNotRunScenariosWhichNeedTheWorker(t *testing.T) {
	l := singleNodeLab(t)
	l.Life.SetState("ready", "")
	addQuestion(l, "pods-01-plain", "kubectl get pods\n")
	addQuestion(l, "pods-02-drain", "kubectl drain cka-worker\n")
	markNeedsWorker(t, l, "pods-02-drain")
	s := serve(t, l)

	code, body, _ := do(t, "POST", s.URL+"/api/env/prepare/pods-02-drain", "")
	if code != 422 || !strings.Contains(body, `"needsFullLab":true`) || !strings.Contains(body, "full lab") {
		t.Errorf("a scenario which needs the worker: %d %s", code, body)
	}
	if len(l.docker.with("bash")) != 0 {
		t.Errorf("its setup ran: %v", l.docker.calls)
	}
	if code, body, _ = do(t, "POST", s.URL+"/api/env/prepare/pods-01-plain", ""); code != 200 {
		t.Errorf("a scenario which doesn't: %d %s", code, body)
	}

	// The same scenario in the full lab runs.
	full := newLab(t)
	full.Life.SetState("ready", "")
	addQuestion(full, "pods-02-drain", "kubectl drain cka-worker\n")
	markNeedsWorker(t, full, "pods-02-drain")
	if code, body, _ = do(t, "POST", serve(t, full).URL+"/api/env/prepare/pods-02-drain", ""); code != 200 {
		t.Errorf("full lab: %d %s", code, body)
	}
}

func TestSingleNodeLabLeavesWorkerScenariosOutOfABatch(t *testing.T) {
	l := singleNodeLab(t)
	l.Life.SetState("ready", "")
	safe := "source /questions/_shared/exam.sh\nfresh_ns demo\n"
	addQuestion(l, "pods-01-a", safe)
	addQuestion(l, "pods-02-b", safe+"kubectl get pods\n")
	addQuestion(l, "pods-03-c", safe+"kubectl get pods\n")
	markNeedsWorker(t, l, "pods-03-c")
	code, body, _ := do(t, "POST", serve(t, l).URL+"/api/env/prepare-parallel", `{"ids":["pods-01-a","pods-02-b","pods-03-c"]}`)
	if code != 200 || strings.TrimSpace(body) != `{"done":["pods-01-a","pods-02-b"],"ok":true}` {
		t.Errorf("batch: %d %s", code, body)
	}
}
