package env

import (
	"context"
	"encoding/json"
	"os"
	"os/exec"
	"path/filepath"
	"reflect"
	"strings"
	"testing"
)

// object is one item of a `kubectl get ns,pv,... -o json`.
type object struct {
	kind, name, owner, claimNS string
}

func (o object) item() map[string]any {
	meta := map[string]any{"name": o.name}
	if o.owner != "" {
		meta["labels"] = map[string]string{ScenarioLabel: o.owner}
	}
	item := map[string]any{"kind": o.kind, "metadata": meta}
	if o.claimNS != "" {
		item["spec"] = map[string]any{"claimRef": map[string]string{"namespace": o.claimNS}}
	}
	return item
}

// cluster makes the fake Docker answer like a control plane that has the objects and, for the scenario,
// the list of what it created. It returns the commands that were not reads.
func (l *lab) cluster(list string, objects ...object) {
	items := []map[string]any{}
	for _, o := range objects {
		items = append(items, o.item())
	}
	body, _ := json.Marshal(map[string]any{"kind": "List", "items": items})
	l.docker.answer = func(cmd []string) (int, string) {
		switch {
		case len(cmd) > 5 && cmd[1] == "exec" && cmd[3] == "sh" && cmd[4] == "-c":
			return 0, list
		case len(cmd) > 5 && cmd[3] == "kubectl" && cmd[5] == "get":
			return 0, string(body)
		}
		return -2, ""
	}
}

const id = "pods-01-run"

func TestLeftoversFindsWhatTheLabelAndTheListSay(t *testing.T) {
	l := newLab(t)
	l.cluster("namespace listed-only\ndir /course/a\nfile /course/a/f\nfile /course/b/g\npv listed-pv\nclusterrole listed-role\n",
		object{kind: "Namespace", name: "labelled", owner: id},
		object{kind: "Namespace", name: "listed-only"},
		object{kind: "Namespace", name: "someone-elses", owner: "other-02-x"},
		object{kind: "Namespace", name: "unrelated"},
		object{kind: "PersistentVolume", name: "labelled-pv", owner: id},
		object{kind: "PersistentVolume", name: "listed-pv"},
		object{kind: "ClusterRole", name: "listed-role"},
		object{kind: "ClusterRole", name: "view"},
		object{kind: "StorageClass", name: "sc-labelled", owner: id},
		object{kind: "PersistentVolume", name: "left-by-a-claim", claimNS: "labelled"},
		object{kind: "PersistentVolume", name: "claimed-elsewhere", claimNS: "unrelated"},
	)
	got, err := l.Leftovers(context.Background(), id)
	if err != nil {
		t.Fatal(err)
	}
	want := Leftovers{
		Namespaces: []string{"labelled", "listed-only"},
		Paths:      []string{"/course/a", "/course/a/f", "/course/b/g"},
		Cluster: []ClusterObject{{"ClusterRole", "listed-role"}, {"PersistentVolume", "labelled-pv"},
			{"PersistentVolume", "left-by-a-claim"}, {"PersistentVolume", "listed-pv"}, {"StorageClass", "sc-labelled"}},
	}
	if !reflect.DeepEqual(got, want) {
		t.Fatalf("got  %+v\nwant %+v", got, want)
	}
	for _, c := range l.docker.calls {
		if len(c) > 3 && c[3] == "kubectl" && c[5] != "get" {
			t.Errorf("finding things must change nothing: %q", c)
		}
	}
}

func TestLeftoversTrustsTheLabelOverTheList(t *testing.T) {
	l := newLab(t)
	// The list still names these, but another scenario has made objects of the same names since.
	l.cluster("namespace taken\npv taken-pv\n",
		object{kind: "Namespace", name: "taken", owner: "other-02-x"},
		object{kind: "PersistentVolume", name: "taken-pv", owner: "other-02-x"},
		object{kind: "PersistentVolume", name: "claim-of-another", owner: "other-02-x", claimNS: "taken"})
	got, err := l.Leftovers(context.Background(), id)
	if err != nil || !got.Empty() {
		t.Fatalf("%+v %v", got, err)
	}
}

func TestLeftoversIgnoresWhatMustNeverBeRemoved(t *testing.T) {
	l := newLab(t)
	l.cluster(strings.Join([]string{
		"namespace kube-system", "namespace default", "namespace kube-public", "namespace local-path-storage",
		"dir /course", "dir /etc", "dir /course/../etc", "dir /course/a b", "file /course/a/../../x", "dir course/rel",
		"node cka-worker", "crd things.example.com", "secret x", "namespace Upper_Case", "garbage", "",
	}, "\n"),
		object{kind: "Namespace", name: "kube-system"}, object{kind: "Namespace", name: "default"},
		object{kind: "Namespace", name: "kube-public", owner: id}, object{kind: "Namespace", name: "local-path-storage", owner: id})
	got, err := l.Leftovers(context.Background(), id)
	if err != nil || !got.Empty() {
		t.Fatalf("%+v %v", got, err)
	}
}

func TestLeftoversWithNothingListedOrCreated(t *testing.T) {
	l := newLab(t)
	l.cluster("")
	got, err := l.Leftovers(context.Background(), id)
	if err != nil || !got.Empty() {
		t.Fatalf("%+v %v", got, err)
	}
	// The list is read in a way that a missing file is not an error: cat is only run if there is one.
	read := l.docker.with("docker", "exec", "cka-control-plane", "sh", "-c")
	if len(read) != 1 || !strings.Contains(read[0][5], "if [ -f") || read[0][7] != FootprintDir+"/"+id {
		t.Fatalf("%q", read)
	}
}

func TestLeftoversErrors(t *testing.T) {
	l := newLab(t)
	for _, bad := range []string{"", "../x", "a b", "-x", "a/b", "x;y"} {
		if _, err := l.Leftovers(context.Background(), bad); err == nil {
			t.Errorf("%q is not a scenario id", bad)
		}
		if err := l.RemoveLeftovers(context.Background(), bad, Leftovers{}); err == nil {
			t.Errorf("%q is not a scenario id", bad)
		}
	}
	if len(l.docker.calls) != 0 {
		t.Fatalf("nothing should have run: %q", l.docker.calls)
	}

	l.docker.answer = func(cmd []string) (int, string) { return 1, "Cannot connect to the Docker daemon" }
	if _, err := l.Leftovers(context.Background(), id); err == nil || !strings.Contains(err.Error(), "Docker daemon") {
		t.Errorf("an unreadable list must be an error: %v", err)
	}
	l.docker.answer = func(cmd []string) (int, string) {
		if cmd[3] == "kubectl" {
			return 1, "the server is down"
		}
		return 0, ""
	}
	if _, err := l.Leftovers(context.Background(), id); err == nil || !strings.Contains(err.Error(), "server is down") {
		t.Errorf("a failed listing must be an error: %v", err)
	}
	l.docker.answer = func(cmd []string) (int, string) {
		if cmd[3] == "kubectl" {
			return 0, "not json"
		}
		return 0, ""
	}
	if _, err := l.Leftovers(context.Background(), id); err == nil {
		t.Error("an unreadable listing must be an error")
	}
}

func TestRemoveLeftoversOrder(t *testing.T) {
	l := newLab(t)
	err := l.RemoveLeftovers(context.Background(), id, Leftovers{
		Namespaces: []string{"b", "a"},
		Paths:      []string{"/course/a", "/course/b/f"},
		Cluster: []ClusterObject{{"PersistentVolume", "pv-1"}, {"ClusterRole", "r-1"}, {"PersistentVolume", "pv-2"},
			{"StorageClass", "sc"}},
	})
	if err != nil {
		t.Fatal(err)
	}
	cp, kc := "cka-control-plane", "--kubeconfig=/etc/kubernetes/admin.conf"
	want := [][]string{
		{"docker", "exec", cp, "kubectl", kc, "delete", "namespace", "b", "a", "--wait=false", "--ignore-not-found"},
		{"docker", "exec", cp, "rm", "-rf", "--", "/course/a", "/course/b/f"},
		{"docker", "exec", cp, "sh", "-c", pruneParents, "kd", "/course/a", "/course/b/f"},
		{"docker", "exec", cp, "kubectl", kc, "delete", "clusterrole", "r-1", "--wait=false", "--ignore-not-found"},
		{"docker", "exec", cp, "kubectl", kc, "delete", "persistentvolume", "pv-1", "pv-2", "--wait=false", "--ignore-not-found"},
		{"docker", "exec", cp, "kubectl", kc, "delete", "storageclass", "sc", "--wait=false", "--ignore-not-found"},
		{"docker", "exec", cp, "rm", "-f", "--", FootprintDir + "/" + id},
	}
	if !reflect.DeepEqual(l.docker.calls, want) {
		t.Fatalf("got\n%q\nwant\n%q", l.docker.calls, want)
	}
}

func TestRemoveLeftoversNeverTouchesWhatItShouldNot(t *testing.T) {
	l := newLab(t)
	err := l.RemoveLeftovers(context.Background(), id, Leftovers{
		Namespaces: []string{"kube-system", "default", "kube-public", "Bad Name", "ok-ns"},
		Paths:      []string{"/", "/course", "/course/../etc", "/etc/passwd", "/course/a b", "/course/x/", "/course/ok"},
		Cluster: []ClusterObject{{"Node", "cka-worker"}, {"CustomResourceDefinition", "x.example.com"},
			{"ClusterRole", "Not A Name"}, {"ClusterRole", "fine"}},
	})
	if err == nil {
		t.Fatal("what it refused must be reported")
	}
	for _, refused := range []string{"kube-system", "default", "kube-public", "Bad Name", `"/"`, `"/course"`, "/course/../etc",
		"/etc/passwd", "/course/a b", "/course/x/", "node/cka-worker", "customresourcedefinition/x.example.com", "Not A Name"} {
		if !strings.Contains(err.Error(), refused) {
			t.Errorf("%s: not reported as refused in %v", refused, err)
		}
	}
	for _, c := range l.docker.calls {
		for _, w := range c {
			switch w {
			case "kube-system", "default", "kube-public", "/", "/course", "/etc/passwd", "cka-worker", "x.example.com":
				t.Errorf("must not appear in %q", c)
			}
		}
	}
	// What was fine was still removed, and the list is kept, because something was not.
	want := [][]string{
		{"docker", "exec", "cka-control-plane", "kubectl", "--kubeconfig=/etc/kubernetes/admin.conf", "delete", "namespace", "ok-ns", "--wait=false", "--ignore-not-found"},
		{"docker", "exec", "cka-control-plane", "rm", "-rf", "--", "/course/ok"},
		{"docker", "exec", "cka-control-plane", "sh", "-c", pruneParents, "kd", "/course/ok"},
		{"docker", "exec", "cka-control-plane", "kubectl", "--kubeconfig=/etc/kubernetes/admin.conf", "delete", "clusterrole", "fine", "--wait=false", "--ignore-not-found"},
	}
	if !reflect.DeepEqual(l.docker.calls, want) {
		t.Fatalf("got\n%q\nwant\n%q", l.docker.calls, want)
	}
}

// The empty directories that mkdir -p made above a removed path go too, up to /course, and nothing else does.
func TestPruningParentsRemovesOnlyEmptyOnesUpToCourse(t *testing.T) {
	root := t.TempDir()
	script := strings.ReplaceAll(pruneParents, "/course", root)
	mk := func(paths ...string) {
		for _, p := range paths {
			os.MkdirAll(filepath.Join(root, p), 0o755)
		}
	}
	mk("api/40", "etcd/36", "etcd/37", "kept/1")
	os.WriteFile(filepath.Join(root, "kept", "notes"), nil, 0o644)
	// The paths themselves are already removed (rm -rf did that).
	os.Remove(filepath.Join(root, "api", "40"))
	os.Remove(filepath.Join(root, "etcd", "36"))
	os.Remove(filepath.Join(root, "kept", "1"))
	args := []string{"-c", script, "kd"}
	for _, p := range []string{"api/40", "etcd/36", "kept/1", "deep/a/b/c"} {
		args = append(args, filepath.Join(root, p))
	}
	if out, err := exec.Command("sh", args...).CombinedOutput(); err != nil {
		t.Fatalf("%v: %s", err, out)
	}
	exists := func(p string) bool { _, err := os.Stat(filepath.Join(root, p)); return err == nil }
	if exists("api") {
		t.Error("an empty parent is removed")
	}
	if !exists("etcd") || !exists("etcd/37") {
		t.Error("a parent with something else in it stays")
	}
	if !exists("kept") {
		t.Error("a parent with a file stays")
	}
	if _, err := os.Stat(root); err != nil {
		t.Error("/course itself stays")
	}
}

func TestRemoveLeftoversGoesOnAfterAFailureAndKeepsTheList(t *testing.T) {
	l := newLab(t)
	l.docker.answer = func(cmd []string) (int, string) {
		if cmd[3] == "kubectl" && cmd[6] == "namespace" {
			return 1, "namespaces is forbidden"
		}
		return -2, ""
	}
	err := l.RemoveLeftovers(context.Background(), id, Leftovers{
		Namespaces: []string{"a"}, Paths: []string{"/course/a"}, Cluster: []ClusterObject{{"StorageClass", "sc"}}})
	if err == nil || !strings.Contains(err.Error(), "forbidden") {
		t.Fatalf("%v", err)
	}
	if len(l.docker.with("docker", "exec", "cka-control-plane", "rm", "-rf")) != 1 ||
		len(l.docker.with("docker", "exec", "cka-control-plane", "kubectl", "--kubeconfig=/etc/kubernetes/admin.conf", "delete", "storageclass")) != 1 {
		t.Fatalf("the other steps must still run: %q", l.docker.calls)
	}
	if len(l.docker.with("docker", "exec", "cka-control-plane", "rm", "-f")) != 0 {
		t.Fatal("the list must stay until everything is removed")
	}
}

func TestCleanScenarioFindsAndRemoves(t *testing.T) {
	l, k := newKubeLab(t, "dir /course/a\n")
	k.ns["demo"] = &fakeNS{owner: id}
	k.ns["other"] = &fakeNS{owner: "x-01-y"}
	k.paths["/course/a"] = true
	got, err := l.CleanScenario(context.Background(), id)
	if err != nil {
		t.Fatal(err)
	}
	if !reflect.DeepEqual(got, Leftovers{Namespaces: []string{"demo"}, Paths: []string{"/course/a"}}) {
		t.Fatalf("%+v", got)
	}
	deleted := l.docker.with("docker", "exec", "cka-control-plane", "kubectl", "--kubeconfig=/etc/kubernetes/admin.conf", "delete")
	if len(deleted) != 1 || strings.Join(deleted[0][6:], " ") != "namespace demo --wait=false --ignore-not-found" {
		t.Fatalf("%q", deleted)
	}
}

func TestCleanScenarioWithNothingLeftOnlyForgetsTheList(t *testing.T) {
	l := newLab(t)
	l.cluster("namespace gone\n") // recorded, and already removed
	got, err := l.CleanScenario(context.Background(), id)
	if err != nil || !got.Empty() {
		t.Fatalf("%+v %v", got, err)
	}
	if n := len(l.docker.with("docker", "exec", "cka-control-plane", "kubectl", "--kubeconfig=/etc/kubernetes/admin.conf", "delete")); n != 0 {
		t.Fatalf("%d deletes", n)
	}
	if len(l.docker.with("docker", "exec", "cka-control-plane", "rm", "-f")) != 1 {
		t.Fatal("the list is forgotten")
	}
}

// Nothing found and nothing recorded: nothing says the cluster is clean, whatever the recording failed at.
func TestCleanScenarioWithoutAnyRecordIsAnError(t *testing.T) {
	l := newLab(t)
	l.cluster("")
	got, err := l.CleanScenario(context.Background(), id)
	if err == nil || !strings.Contains(err.Error(), "nothing records what "+id+" created") {
		t.Fatalf("%+v %v", got, err)
	}
	if len(l.docker.with("docker", "exec", "cka-control-plane", "rm")) != 0 {
		t.Fatal("nothing is removed")
	}
	// Finding things by their label is a record too: they are removed.
	l, k := newKubeLab(t, "")
	k.ns["demo"] = &fakeNS{owner: id}
	if _, err := l.CleanScenario(context.Background(), id); err != nil {
		t.Fatal(err)
	}
}

// Leftovers still reads a missing list as an empty one.
func TestLeftoversWithoutAListIsEmpty(t *testing.T) {
	l := newLab(t)
	l.cluster("")
	if got, err := l.Leftovers(context.Background(), id); err != nil || !got.Empty() {
		t.Fatalf("%+v %v", got, err)
	}
}
