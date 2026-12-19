package env

import (
	"context"
	"fmt"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"sync"
	"testing"
	"time"
)

const nodesNow = "cka-control-plane <no value> [map[effect:NoSchedule key:node-role.kubernetes.io/control-plane]] map[a:b]\ncka-worker <no value> <no value> map[a:b]"

func TestParseSnapshot(t *testing.T) {
	out := "#objects\nNamespace\t\tdefault\nClusterRole\t\tsystem:node\nPod\tdefault\tweb\nwarning\n#nodes\n" +
		nodesNow + "\n#course\nx\ny\n#end\n"
	snap, ok := parseSnapshot(out)
	if !ok || len(snap.objects) != 2 || !snap.objects[object{"Pod", "default", "web"}] || !snap.course["y"] || len(snap.nodes) != 2 {
		t.Fatalf("%v %+v", ok, snap)
	}
	for name, cut := range map[string]string{"no end": "#end\n", "no nodes": "#nodes\n" + nodesNow + "\n"} {
		if _, ok := parseSnapshot(strings.Replace(out, cut, "", 1)); ok {
			t.Errorf("%s: an incomplete snapshot must not be taken", name)
		}
	}
	if _, ok := parseSnapshot(""); ok {
		t.Error("empty")
	}
}

func TestPlanCleanup(t *testing.T) {
	base := snapshot{objects: map[object]bool{{"Namespace", "", "default"}: true, {"Pod", "default", "old"}: true},
		course: map[string]bool{"keep": true}}
	now := snapshot{objects: map[object]bool{{"Namespace", "", "default"}: true, {"Pod", "default", "old"}: true,
		{"Namespace", "", "demo"}: true, {"PersistentVolume", "", "demo-pv"}: true, {"Pod", "default", "mine"}: true},
		course: map[string]bool{"keep": true, "new": true}}
	c, missing := planCleanup(base, now)
	if len(missing) != 0 || !slices.Equal(c.namespaces, []string{"demo"}) || !slices.Equal(c.course, []string{"new"}) ||
		len(c.cluster) != 1 || c.cluster[0].name != "demo-pv" || len(c.inDefault) != 1 || c.inDefault[0].name != "mine" {
		t.Fatalf("%+v %v", c, missing)
	}
	delete(now.objects, object{"Pod", "default", "old"})
	if _, missing := planCleanup(base, now); !slices.Equal(missing, []string{"Pod/old in default"}) {
		t.Fatalf("%v", missing)
	}
	if c, _ := planCleanup(base, base); !c.empty() {
		t.Fatal("nothing is new")
	}
}

// fakeKube is a cluster that the fake Docker answers for: what is in it, and what is deleted from it.
type fakeKube struct {
	mu        sync.Mutex
	objects   map[object]bool
	nodes     string
	course    map[string]bool
	keep      map[string]bool // objects whose deletion never finishes
	adds      []object        // what a setup (and the person after it) puts in
	addCourse string
	onSetup   func(*fakeKube) // what else happens while the person works
	deleted   []string
}

func newFakeKube() *fakeKube {
	return &fakeKube{
		objects: map[object]bool{{"Namespace", "", "default"}: true, {"Namespace", "", "kube-system"}: true,
			{"ConfigMap", "default", "kube-root-ca.crt"}: true},
		nodes: nodesNow, course: map[string]bool{}, keep: map[string]bool{},
		adds:      []object{{"Namespace", "", "demo"}, {"PersistentVolume", "", "demo-pv"}, {"Pod", "default", "mine"}},
		addCourse: "demo-dir",
	}
}

func (k *fakeKube) snapshot() string {
	var b strings.Builder
	b.WriteString("#objects\n")
	for o := range k.objects {
		fmt.Fprintf(&b, "%s\t%s\t%s\n", o.kind, o.namespace, o.name)
	}
	b.WriteString("#nodes\n" + k.nodes + "\n#course\n")
	for c := range k.course {
		b.WriteString(c + "\n")
	}
	b.WriteString("#end\n")
	return b.String()
}

func (k *fakeKube) answer(cmd []string) (int, string) {
	k.mu.Lock()
	defer k.mu.Unlock()
	last := cmd[len(cmd)-1]
	switch {
	case cmd[0] == "docker" && len(cmd) > 5 && cmd[1] == "exec" && last == snapshotScript:
		return 0, k.snapshot()
	case cmd[0] == "bash" && len(cmd) > 2 && cmd[2] == runSetup:
		for _, o := range k.adds {
			k.objects[o] = true
		}
		k.course[k.addCourse] = true
		if k.onSetup != nil {
			k.onSetup(k)
		}
		return 0, ""
	case cmd[0] == "docker" && slices.Contains(cmd, "kubectl") && slices.Contains(cmd, "delete"):
		args := cmd[slices.Index(cmd, "delete")+1:]
		k.deleted = append(k.deleted, strings.Join(args, " "))
		if args[0] == "-n" {
			args = args[2:]
		}
		for _, a := range args {
			if strings.HasPrefix(a, "--") {
				continue
			}
			for o := range k.objects {
				if a == "namespace" || k.keep[o.name] {
					continue
				}
				if a == strings.ToLower(o.kind)+"/"+o.name || (o.kind == "Namespace" && a == o.name) {
					delete(k.objects, o)
				}
			}
		}
		return 0, ""
	case cmd[0] == "docker" && slices.Contains(cmd, "rm"):
		delete(k.course, strings.TrimPrefix(last, "/course/"))
		k.deleted = append(k.deleted, "rm "+last)
		return 0, ""
	}
	return -2, ""
}

// keptLab is a lab with a cluster that was just created, and the question pods-01-ok to open in it.
func keptLab(t *testing.T) (*lab, *fakeKube) {
	t.Helper()
	l := newLab(t)
	l.cfg.RecycleTimeout = 200 * time.Millisecond
	k := newFakeKube()
	l.docker.answer = k.answer
	l.docker.running = []string{"cka-control-plane", "cka-worker"}
	l.Life.SetState("ready", "")
	l.freshCluster()
	addQuestion(l, "pods-01-ok", "source /questions/_shared/exam.sh\nfresh_ns demo\n")
	return l, k
}

func (l *lab) openLeave(t *testing.T, qid string) {
	t.Helper()
	if _, found, busy, err := l.Prepare(context.Background(), qid); !found || busy || err != nil {
		t.Fatalf("prepare %s: found=%v busy=%v err=%v", qid, found, busy, err)
	}
	l.Life.Acquire("tab")
	l.Life.Release("tab", true, true)
	l.Life.Wait()
}

func (l *lab) kindDeletes() int { return len(l.docker.with("kind", "delete")) }

func TestLeavingAParallelSafeScenarioKeepsTheCluster(t *testing.T) {
	l, k := keptLab(t)
	l.openLeave(t, "pods-01-ok")
	if l.kindDeletes() != 0 || len(l.docker.with("kind", "create")) != 0 {
		t.Fatal("the cluster must not be replaced")
	}
	for o := range k.objects {
		if o.name == "demo" || o.name == "demo-pv" || o.name == "mine" {
			t.Errorf("%v is still there", o)
		}
	}
	if len(k.course) != 0 || len(k.objects) != 3 {
		t.Errorf("%v %v", k.course, k.objects)
	}
	want := []string{"namespace demo --ignore-not-found --wait=false", "persistentvolume/demo-pv --ignore-not-found --wait=false",
		"-n default pod/mine --ignore-not-found --wait=false", "rm /course/demo-dir"}
	if !slices.Equal(k.deleted, want) {
		t.Errorf("deleted %q, want %q", k.deleted, want)
	}
	if l.Life.State() != "stopped" || len(l.docker.with("docker", "pause")) != 1 {
		t.Errorf("a clean cluster waits paused: %s %s", l.Life.State(), l.Life.Detail())
	}
	if !l.pristine || l.before != nil || l.reused != 1 {
		t.Errorf("pristine=%v before=%v reused=%d", l.pristine, l.before, l.reused)
	}
}

func TestTheNextScenarioIsCleanedTheSameWay(t *testing.T) {
	l, k := keptLab(t)
	l.openLeave(t, "pods-01-ok")
	l.Life.Acquire("tab")
	l.Life.Wait()
	l.openLeave(t, "pods-01-ok")
	if l.kindDeletes() != 0 || l.reused != 2 || len(k.objects) != 3 {
		t.Fatalf("deletes=%d reused=%d objects=%v", l.kindDeletes(), l.reused, k.objects)
	}
}

func TestSettingUpTheSameScenarioAgainKeepsTheOldSnapshot(t *testing.T) {
	l, k := keptLab(t)
	if _, _, _, err := l.Prepare(context.Background(), "pods-01-ok"); err != nil {
		t.Fatal(err)
	}
	k.adds = append(k.adds, object{"Namespace", "", "other"})
	if _, _, _, err := l.Prepare(context.Background(), "pods-01-ok"); err != nil {
		t.Fatal(err)
	}
	l.Life.Acquire("tab")
	l.Life.Release("tab", true, true)
	l.Life.Wait()
	if l.kindDeletes() != 0 || len(k.objects) != 3 {
		t.Fatalf("%v", k.objects)
	}
}

func TestAClusterIsReplacedWhenTheCleanupCannotBeTrusted(t *testing.T) {
	for name, c := range map[string]struct {
		sabotage func(*lab, *fakeKube)
		why      string // what the status says about it
	}{
		"no snapshot yet (the service was restarted)": {func(l *lab, k *fakeKube) { l.unknownCluster() }, ""},
		"something of the snapshot is gone": {func(l *lab, k *fakeKube) {
			k.onSetup = func(k *fakeKube) { delete(k.objects, object{"ConfigMap", "default", "kube-root-ca.crt"}) }
		}, "kube-root-ca.crt"},
		"a node was tainted": {func(l *lab, k *fakeKube) {
			k.onSetup = func(k *fakeKube) { k.nodes = strings.Replace(nodesNow, "cka-worker <no value>", "cka-worker true", 1) }
		}, "a node was changed"},
		"a deletion does not finish": {func(l *lab, k *fakeKube) { k.keep["demo"] = true }, "did not finish deleting"},
		"too many times in a row":    {func(l *lab, k *fakeKube) { l.reused = maxReuse }, ""},
	} {
		t.Run(name, func(t *testing.T) {
			l, k := keptLab(t)
			c.sabotage(l, k)
			l.openLeave(t, "pods-01-ok")
			if l.kindDeletes() == 0 {
				t.Fatalf("the cluster was kept (%s)", l.Life.Detail())
			}
			var log []string
			for _, st := range l.Life.Status().Log {
				log = append(log, st.Text)
			}
			if !strings.Contains(strings.Join(log, "\n"), c.why) {
				t.Errorf("the reason %q is not in the log:\n%s", c.why, strings.Join(log, "\n"))
			}
		})
	}
}

func TestAClusterThatWasCreatedAgainStartsOver(t *testing.T) {
	l, _ := keptLab(t)
	l.reused = 3
	l.freshCluster()
	if l.reused != 0 || !l.pristine {
		t.Fatal(l.reused, l.pristine)
	}
}

func TestWhichScenariosKeepTheCluster(t *testing.T) {
	l := newLab(t)
	for id, files := range map[string]map[string]string{
		"pods-01-plain":     {"setup.sh": "fresh_ns a\n", "check.sh": "pass x\n", "question.md": "Make a pod."},
		"pods-02-system":    {"setup.sh": "fresh_ns a\n", "check.sh": "kubectl -n kube-system get pods\n"},
		"pods-03-hostpath":  {"setup.sh": "fresh_ns a\n", "question.md": "Mount a hostPath volume."},
		"pods-04-node":      {"setup.sh": "on \"$WORKER\" 'true'\n"},
		"pods-05-hostpath2": {"setup.sh": "source /questions/_shared/exam.sh\nkubectl apply -f - <<'Y'\nhostPath:\nY\n"},
	} {
		addQuestion(l, id, files["setup.sh"])
		for name, body := range files {
			os.WriteFile(filepath.Join(l.root, "cka/scenarios/pods", id, name), []byte(body), 0o644)
		}
	}
	want := map[string]bool{"pods-01-plain": true, "pods-02-system": false, "pods-03-hostpath": false, "pods-04-node": false, "pods-05-hostpath2": false}
	for id, ok := range want {
		if got := l.reusable(id); got != ok {
			t.Errorf("%s: %v", id, got)
		}
	}
	addQuestion(l, "pods-06-ok", "source /questions/_shared/exam.sh\nfresh_ns a\n")
	if !l.reusable("pods-06-ok") {
		t.Error("a parallel safe scenario keeps the cluster")
	}
	if l.reusable("pods-99-missing") {
		t.Error("an unknown scenario does not")
	}
}

func TestAnUnsafeScenarioIsNeverKept(t *testing.T) {
	l, _ := keptLab(t)
	addQuestion(l, "pods-02-node", "on \"$WORKER\" 'systemctl stop kubelet'\n")
	l.openLeave(t, "pods-02-node")
	if l.kindDeletes() == 0 {
		t.Fatal("kept")
	}
}

func TestSeveralSetupsAtOnceForgetTheSnapshot(t *testing.T) {
	l, _ := keptLab(t)
	if _, _, _, err := l.Prepare(context.Background(), "pods-01-ok"); err != nil {
		t.Fatal(err)
	}
	if l.before == nil {
		t.Fatal("no snapshot")
	}
	addQuestion(l, "pods-02-ok", "source /questions/_shared/exam.sh\nfresh_ns b\n")
	if _, _, err := l.PrepareParallel(context.Background(), []string{"pods-01-ok", "pods-02-ok"}); err != nil {
		t.Fatal(err)
	}
	if l.before != nil || l.pristine {
		t.Fatal("what ran side by side can't be told apart")
	}
}
