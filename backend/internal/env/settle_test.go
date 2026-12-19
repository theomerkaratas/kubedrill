package env

import (
	"context"
	"encoding/json"
	"fmt"
	"os"
	"strings"
	"sync"
	"syscall"
	"testing"
	"time"
)

// fakeObj is something in a namespace.
type fakeObj struct {
	kind, group, name string
	finalizers        []string
}

// fakeNS is a namespace of the fake cluster.
type fakeNS struct {
	owner       string
	terminating bool
	// A terminating namespace is gone after this many looks at the list of namespaces, unless it is stuck.
	looks int
	// stuck: the namespace controller does not remove it. It is gone only if it is finalized by hand
	// (and only when nothing is left in it) or, when blockedBy says so, once the objects are let go of.
	stuck   bool
	objects []fakeObj
	// finalizer: the namespace's own finalizer, which is what a finalize call takes away.
	finalizer bool
}

// fakeKube is a control plane that answers kubectl and the few shell commands the cleanup runs, with state.
type fakeKube struct {
	mu    sync.Mutex
	list  string // the scenario's list on the control plane
	paths map[string]bool
	ns    map[string]*fakeNS
	// cluster-scoped objects: "persistentvolume/pv-1" -> its owner label; terminating ones in pvStuck
	pvs     map[string]string
	pvStuck map[string]bool
	// controllerDown: nothing removes a namespace's contents, whatever is done to the objects.
	controllerDown bool
	// apiDown: listing the namespaced kinds fails (an aggregated API that does not answer).
	apiDown bool
	// recreate: a namespace that is deleted comes back at once (something else makes it).
	recreate map[string]bool
	log      []string
}

func newFakeKube() *fakeKube {
	return &fakeKube{paths: map[string]bool{}, ns: map[string]*fakeNS{}, pvs: map[string]string{}, pvStuck: map[string]bool{},
		recreate: map[string]bool{}}
}

func (k *fakeKube) did(format string, args ...any) {
	k.log = append(k.log, fmt.Sprintf(format, args...))
}

// logged says whether a command with this text was run.
func (k *fakeKube) logged(prefix string) bool {
	k.mu.Lock()
	defer k.mu.Unlock()
	for _, l := range k.log {
		if strings.HasPrefix(l, prefix) {
			return true
		}
	}
	return false
}

func (k *fakeKube) has(name string) bool {
	k.mu.Lock()
	defer k.mu.Unlock()
	_, ok := k.ns[name]
	return ok
}

// look is one look at the namespaces: those that were going away for long enough are gone now.
func (k *fakeKube) look() {
	for name, n := range k.ns {
		if n.terminating && !n.stuck && !k.controllerDown {
			if n.looks--; n.looks <= 0 {
				delete(k.ns, name)
			}
		}
	}
}

func (k *fakeKube) answer(cmd []string) (int, string) {
	k.mu.Lock()
	defer k.mu.Unlock()
	if len(cmd) < 4 || cmd[0] != "docker" || cmd[1] != "exec" {
		return -2, ""
	}
	if cmd[3] == "sh" {
		return k.shell(cmd[5:])
	}
	if cmd[3] == "rm" {
		k.did("%s", strings.Join(cmd[3:], " "))
		for _, a := range cmd[4:] {
			delete(k.paths, a)
		}
		if cmd[4] == "-f" {
			k.list = ""
		}
		return 0, ""
	}
	if cmd[3] != "kubectl" {
		return -2, ""
	}
	args := cmd[5:]
	k.did("kubectl %s", strings.Join(args, " "))
	switch args[0] {
	case "get":
		return k.get(args[1:])
	case "delete":
		return k.delete(args[1:])
	case "api-resources":
		if k.apiDown {
			return 1, "unable to retrieve the complete list of server APIs: metrics.k8s.io/v1beta1: the server is currently unable to handle the request"
		}
		return 0, "pods\nconfigmaps\ndeployments.apps\n"
	case "patch":
		return k.patch(args[1:])
	}
	return 0, ""
}

// shell answers the control plane's sh -c commands: reading the list, looking for paths, finalizing.
func (k *fakeKube) shell(args []string) (int, string) {
	script := args[0]
	switch {
	case strings.Contains(script, "if [ -f"):
		return 0, k.list
	case strings.Contains(script, "rmdir"):
		k.did("prune parents %s", strings.Join(args[2:], " "))
		return 0, ""
	case strings.Contains(script, "for p in"):
		var present []string
		for _, p := range args[2:] {
			if k.paths[p] {
				present = append(present, p)
			}
		}
		return 0, strings.Join(present, "\n")
	case strings.Contains(script, "/finalize"):
		name := args[2]
		k.did("finalize %s", name)
		n := k.ns[name]
		if n == nil {
			return 1, "NotFound"
		}
		var doc struct {
			Spec struct {
				Finalizers []string `json:"finalizers"`
			} `json:"spec"`
		}
		json.Unmarshal([]byte(args[3]), &doc)
		if len(doc.Spec.Finalizers) != 0 {
			return 1, "the finalize call must empty the finalizers"
		}
		if len(n.objects) == 0 && n.terminating {
			delete(k.ns, name)
		}
		return 0, "{}"
	}
	return -2, ""
}

func (k *fakeKube) get(args []string) (int, string) {
	switch {
	case strings.HasPrefix(args[0], "namespaces,"):
		k.look()
		items := []map[string]any{}
		for name, n := range k.ns {
			meta := map[string]any{"name": name}
			if n.owner != "" {
				meta["labels"] = map[string]string{ScenarioLabel: n.owner}
			}
			items = append(items, map[string]any{"kind": "Namespace", "metadata": meta})
		}
		for ref, owner := range k.pvs {
			kind, name, _ := strings.Cut(ref, "/")
			items = append(items, map[string]any{"kind": map[string]string{"persistentvolume": "PersistentVolume"}[kind],
				"metadata": map[string]any{"name": name, "labels": map[string]string{ScenarioLabel: owner}}})
		}
		body, _ := json.Marshal(map[string]any{"kind": "List", "items": items})
		return 0, string(body)
	case args[0] == "namespace":
		n := k.ns[args[1]]
		if n == nil {
			return 0, ""
		}
		meta := map[string]any{"name": args[1]}
		if n.terminating {
			meta["deletionTimestamp"] = "2026-01-01T00:00:00Z"
		}
		doc := map[string]any{"kind": "Namespace", "metadata": meta, "spec": map[string]any{"finalizers": []string{"kubernetes"}}}
		body, _ := json.Marshal(doc)
		return 0, string(body)
	case strings.HasPrefix(args[0], "pods,"):
		if k.apiDown {
			return 1, "the server is currently unable to handle the request"
		}
		n := k.ns[args[2]]
		items := []map[string]any{}
		if n != nil {
			for _, o := range n.objects {
				api := "v1"
				if o.group != "" {
					api = o.group + "/v1"
				}
				items = append(items, map[string]any{"apiVersion": api, "kind": o.kind,
					"metadata": map[string]any{"name": o.name, "finalizers": o.finalizers}})
			}
		}
		body, _ := json.Marshal(map[string]any{"kind": "List", "items": items})
		return 0, string(body)
	}
	return 0, ""
}

func (k *fakeKube) delete(args []string) (int, string) {
	switch args[0] {
	case "namespace":
		for _, name := range args[1:] {
			if strings.HasPrefix(name, "--") {
				break
			}
			if n := k.ns[name]; n != nil {
				n.terminating = true
				if n.looks == 0 {
					n.looks = 1
				}
			}
			if k.recreate[name] {
				k.ns[name] = &fakeNS{owner: k.ns[name].owner}
			}
		}
	case "persistentvolume":
		for _, name := range args[1:] {
			if strings.HasPrefix(name, "--") {
				break
			}
			if !k.pvStuck["persistentvolume/"+name] {
				delete(k.pvs, "persistentvolume/"+name)
			}
		}
	}
	return 0, ""
}

func (k *fakeKube) patch(args []string) (int, string) {
	ref := args[0]
	if kind, name, ok := strings.Cut(ref, "/"); ok && args[1] == "-n" {
		// An object of a namespace: let go of its finalizers. With the namespace controller working, a namespace
		// that was stuck on them goes away.
		_ = kind
		n := k.ns[args[2]]
		if n == nil {
			return 1, `Error from server (NotFound): ` + ref
		}
		for i, o := range n.objects {
			if o.name == name {
				n.objects[i].finalizers = nil
				if !k.controllerDown {
					n.objects = append(n.objects[:i], n.objects[i+1:]...)
				}
				break
			}
		}
		if len(n.objects) == 0 && !k.controllerDown {
			delete(k.ns, args[2]) // the namespace controller finishes at once
		}
		return 0, "patched"
	}
	// cluster-scoped: kind name
	key := args[0] + "/" + args[1]
	delete(k.pvStuck, key)
	return 0, "patched"
}

// kube returns a lab over a fake cluster that has this footprint list.
func newKubeLab(t *testing.T, list string) (*lab, *fakeKube) {
	t.Helper()
	l := newLab(t)
	k := newFakeKube()
	k.list = list
	l.docker.answer = k.answer
	return l, k
}

func TestCleanScenarioWaitsForATerminatingNamespaceToBeGone(t *testing.T) {
	l, k := newKubeLab(t, "namespace demo\n")
	k.ns["demo"] = &fakeNS{owner: id, looks: 5}
	l.cfg.NamespaceWait = time.Second
	if _, err := l.CleanScenario(context.Background(), id); err != nil {
		t.Fatal(err)
	}
	if k.has("demo") {
		t.Fatal("it must not return while the namespace is still there")
	}
	if k.logged("finalize") || k.logged("kubectl patch") {
		t.Fatalf("nothing was stuck, so nothing is forced: %q", k.log)
	}
	if !k.logged("rm -f") {
		t.Fatal("the list is forgotten once it is clean")
	}
}

func TestCleanScenarioLetsGoOfWhatHoldsANamespace(t *testing.T) {
	l, k := newKubeLab(t, "namespace demo\n")
	k.ns["demo"] = &fakeNS{owner: id, stuck: true, objects: []fakeObj{
		{kind: "PersistentVolumeClaim", name: "data", finalizers: []string{"example.com/protect"}},
		{kind: "Deployment", group: "apps", name: "web", finalizers: []string{"foregroundDeletion"}},
	}}
	if _, err := l.CleanScenario(context.Background(), id); err != nil {
		t.Fatal(err)
	}
	if k.has("demo") {
		t.Fatal("the namespace is gone")
	}
	for _, want := range []string{
		"kubectl patch persistentvolumeclaim/data -n demo", "kubectl patch deployment.apps/web -n demo"} {
		if !k.logged(want) {
			t.Errorf("%q not run in %q", want, k.log)
		}
	}
	if k.logged("finalize") {
		t.Error("the namespace went by itself once the objects were let go of")
	}
}

func TestCleanScenarioFinalizesANamespaceThatHasNothingLeft(t *testing.T) {
	l, k := newKubeLab(t, "namespace demo\n")
	k.ns["demo"] = &fakeNS{owner: id, stuck: true}
	if _, err := l.CleanScenario(context.Background(), id); err != nil {
		t.Fatal(err)
	}
	if k.has("demo") || !k.logged("finalize demo") {
		t.Fatalf("%v %q", k.has("demo"), k.log)
	}
}

// Contents that cannot go (no controller to remove them) must not be orphaned by finalizing the namespace.
func TestCleanScenarioDoesNotFinalizeWhatStillHasContents(t *testing.T) {
	l, k := newKubeLab(t, "namespace demo\n")
	k.controllerDown = true
	k.ns["demo"] = &fakeNS{owner: id, stuck: true, objects: []fakeObj{{kind: "Pod", name: "p"}}}
	_, err := l.CleanScenario(context.Background(), id)
	if err == nil || !strings.Contains(err.Error(), "namespaces demo") {
		t.Fatalf("%v", err)
	}
	if k.logged("finalize") {
		t.Fatalf("must not finalize: %q", k.log)
	}
	if !k.has("demo") {
		t.Fatal("it is left as it is")
	}
	if k.logged("rm -f") {
		t.Fatal("the list is kept: the scenario is not clean")
	}
}

func TestCleanScenarioDoesNotForceWhatItCannotListSafely(t *testing.T) {
	l, k := newKubeLab(t, "namespace demo\n")
	k.apiDown = true // an API that does not answer: what is in the namespace can't be told
	k.ns["demo"] = &fakeNS{owner: id, stuck: true}
	if _, err := l.CleanScenario(context.Background(), id); err == nil {
		t.Fatal("must be an error")
	}
	if k.logged("finalize") || k.logged("kubectl patch") {
		t.Fatalf("nothing is forced blind: %q", k.log)
	}
}

func TestCleanScenarioNeverForcesANamespaceThatIsNotBeingDeleted(t *testing.T) {
	l, k := newKubeLab(t, "namespace demo\n")
	k.recreate["demo"] = true // deleted and made again at once, so what is found is a new one
	k.ns["demo"] = &fakeNS{owner: id}
	_, err := l.CleanScenario(context.Background(), id)
	if err == nil {
		t.Fatal("a namespace that is still there is not clean")
	}
	if k.logged("finalize") || k.logged("kubectl patch") {
		t.Fatalf("a namespace that is not being deleted is left alone: %q", k.log)
	}
}

func TestCleanScenarioVerifiesPathsAndClusterObjects(t *testing.T) {
	l, k := newKubeLab(t, "dir /course/a\npv demo-pv\n")
	k.paths["/course/a"] = true
	k.pvs["persistentvolume/demo-pv"] = id
	if _, err := l.CleanScenario(context.Background(), id); err != nil {
		t.Fatal(err)
	}
	if k.paths["/course/a"] || len(k.pvs) != 0 {
		t.Fatalf("%v %v", k.paths, k.pvs)
	}

	// A volume that stays Terminating is let go of, and then removed.
	l, k = newKubeLab(t, "pv demo-pv\n")
	k.pvs["persistentvolume/demo-pv"] = id
	k.pvStuck["persistentvolume/demo-pv"] = true
	if _, err := l.CleanScenario(context.Background(), id); err != nil {
		t.Fatal(err)
	}
	if len(k.pvs) != 0 || !k.logged("kubectl patch persistentvolume demo-pv") {
		t.Fatalf("%v %q", k.pvs, k.log)
	}
}

// A path that is still there after rm -rf is not clean, and the list is kept.
func TestCleanScenarioIsNotCleanWhileAFileRemains(t *testing.T) {
	l, k := newKubeLab(t, "dir /course/a\n")
	k.paths["/course/a"] = true
	l.docker.answer = func(cmd []string) (int, string) {
		if len(cmd) > 5 && cmd[3] == "rm" && cmd[4] == "-rf" {
			return 0, "" // it says it removed it, and did not
		}
		return k.answer(cmd)
	}
	_, err := l.CleanScenario(context.Background(), id)
	if err == nil || !strings.Contains(err.Error(), "/course/a") {
		t.Fatalf("%v", err)
	}
	if k.logged("rm -f") {
		t.Fatal("the list is kept")
	}
}

func TestCleanScenarioIsNotCleanIfTheClusterCannotBeLookedAt(t *testing.T) {
	l, k := newKubeLab(t, "namespace demo\n")
	k.ns["demo"] = &fakeNS{owner: id, looks: 1}
	fails := false
	l.docker.answer = func(cmd []string) (int, string) {
		if fails && len(cmd) > 6 && cmd[3] == "kubectl" && cmd[5] == "get" {
			return 1, "the server was unable to return a response"
		}
		if len(cmd) > 6 && cmd[3] == "kubectl" && cmd[5] == "delete" {
			fails = true
		}
		return k.answer(cmd)
	}
	if _, err := l.CleanScenario(context.Background(), id); err == nil ||
		!strings.Contains(err.Error(), "unable to return a response") {
		t.Fatalf("a cluster that can't be looked at can't be said to be clean: %v", err)
	}
}

func TestCleanScenarioStopsWaitingWhenItsContextEnds(t *testing.T) {
	l, k := newKubeLab(t, "namespace demo\n")
	k.ns["demo"] = &fakeNS{owner: id, stuck: true, objects: []fakeObj{{kind: "Pod", name: "p"}}}
	k.controllerDown = true
	l.cfg.NamespaceWait, l.cfg.ForceWait = time.Hour, time.Hour // it would wait for ever
	ctx, cancel := context.WithTimeout(context.Background(), 100*time.Millisecond)
	defer cancel()
	done := make(chan error, 1)
	go func() { _, err := l.CleanScenario(ctx, id); done <- err }()
	select {
	case err := <-done:
		if err == nil {
			t.Fatal("must be an error")
		}
	case <-time.After(5 * time.Second):
		t.Fatal("did not stop")
	}
}

// What the setup that comes next does with a namespace of the same name: it is not there any more, so it is
// made, and does not meet AlreadyExists.
func TestTheNextSetupDoesNotMeetANamespaceThatIsStillTerminating(t *testing.T) {
	l, k := newKubeLab(t, "namespace demo\n")
	k.ns["demo"] = &fakeNS{owner: id, looks: 20}
	l.cfg.NamespaceWait = 10 * time.Second
	l.Life.ParallelSafe = func(string) (bool, string) { return true, "" }
	ctx := context.Background()

	l.Life.SetState("ready", "")
	l.Life.Acquire("tab")
	if _, ok, err := l.Life.Prepare(ctx, id, nil, func() (any, error) { return nil, nil }); !ok || err != nil {
		t.Fatal(ok, err)
	}
	l.Life.Release("tab", true, true) // leaves the scenario: a tick at once
	l.Life.Wait()

	// By now the cleanup has ended, and so has the wait for the namespace.
	l.Life.Acquire("tab2")
	var existed bool
	_, ok, err := l.Life.Prepare(ctx, "next-01-x", nil, func() (any, error) {
		k.mu.Lock()
		defer k.mu.Unlock()
		if k.ns["demo"] != nil {
			existed = true
			return nil, fmt.Errorf("Error from server (AlreadyExists): namespaces \"demo\" already exists")
		}
		k.ns["demo"] = &fakeNS{owner: "next-01-x"}
		return nil, nil
	})
	if !ok || err != nil || existed {
		t.Fatalf("ok=%v err=%v existed=%v log=%q", ok, err, existed, k.log)
	}
}

// A setup accepted while the cleanup is still waiting for the namespace waits for it, and then makes it.
func TestASetupAcceptedDuringTheWaitStartsAfterTheNamespaceIsGone(t *testing.T) {
	l, k := newKubeLab(t, "namespace demo\n")
	k.ns["demo"] = &fakeNS{owner: id, looks: 30}
	l.cfg.NamespaceWait = 10 * time.Second
	l.cfg.SettleGap = 2 * time.Millisecond
	l.Life.ParallelSafe = func(string) (bool, string) { return true, "" }
	ctx := context.Background()

	l.Life.SetState("ready", "")
	l.Life.Acquire("tab")
	if _, ok, err := l.Life.Prepare(ctx, id, nil, func() (any, error) { return nil, nil }); !ok || err != nil {
		t.Fatal(ok, err)
	}
	l.Life.Release("tab", true, true)
	// The cleanup started, and the lock was handed back.
	for deadline := time.Now().Add(5 * time.Second); !l.Life.cleaning() || l.Life.Locked(); {
		if time.Now().After(deadline) {
			t.Fatal("no cleanup started")
		}
		time.Sleep(time.Millisecond)
	}
	l.Life.Acquire("tab2")
	var existed bool
	_, ok, err := l.Life.Prepare(ctx, "next-01-x", nil, func() (any, error) {
		k.mu.Lock()
		defer k.mu.Unlock()
		existed = k.ns["demo"] != nil
		return nil, nil
	})
	if !ok || err != nil || existed {
		t.Fatalf("ok=%v err=%v: the setup started while demo was still there (%v)", ok, err, existed)
	}
}

// What the checker does: it holds the lock shared while it runs, and gives up at once if it can't.
func checkLockShared(t *testing.T, path string) (*os.File, error) {
	f, err := os.OpenFile(path, os.O_RDWR|os.O_CREATE, 0o666)
	if err != nil {
		t.Fatal(err)
	}
	if err := syscall.Flock(int(f.Fd()), syscall.LOCK_SH|syscall.LOCK_NB); err != nil {
		f.Close()
		return nil, err
	}
	return f, nil
}

// A check that is running keeps the cleanup from starting at all, and the cleanup, once it runs, keeps checks
// out until it has ended, however long it waits for a namespace.
func TestACheckAndTheCleanupNeverOverlap(t *testing.T) {
	l, k := newKubeLab(t, "namespace demo\n")
	k.ns["demo"] = &fakeNS{owner: id, looks: 40}
	l.cfg.NamespaceWait = 10 * time.Second
	l.cfg.SettleGap = 2 * time.Millisecond
	l.Life.ParallelSafe = func(string) (bool, string) { return true, "" }
	ctx := context.Background()

	l.Life.SetState("ready", "")
	l.Life.Acquire("tab")
	if _, ok, err := l.Life.Prepare(ctx, id, nil, func() (any, error) { return nil, nil }); !ok || err != nil {
		t.Fatal(ok, err)
	}

	// A check is running (the checker holds the lock shared).
	check, err := checkLockShared(t, l.cfg.CheckLock)
	if err != nil {
		t.Fatal(err)
	}
	l.Life.Release("tab", true, true)
	l.Life.Wait()
	if l.Life.cleaning() || k.logged("kubectl delete") {
		t.Fatalf("nothing is removed under a check: %q", k.log)
	}
	check.Close()

	// The check is over: the cleanup starts, and holds checks out until it has ended.
	l.Life.Acquire("tab")
	l.Life.Release("tab", true, true)
	for deadline := time.Now().Add(5 * time.Second); !l.Life.cleaning(); {
		if time.Now().After(deadline) {
			t.Fatal("no cleanup started")
		}
		time.Sleep(time.Millisecond)
	}
	for l.Life.cleaning() {
		if f, err := checkLockShared(t, l.cfg.CheckLock); err == nil {
			// The cleanup lets go of the guard after it has ended, so a check that got in is only a fault if the
			// cleanup was still running once it had.
			running := l.Life.cleaning()
			f.Close()
			if running {
				t.Fatal("a check got in while the cleanup was waiting for the namespace")
			}
		}
		time.Sleep(time.Millisecond)
	}
	// The cleanup is over, and the guard is let go of just after.
	var f *os.File
	for deadline := time.Now().Add(5 * time.Second); f == nil; {
		if f, err = checkLockShared(t, l.cfg.CheckLock); err != nil && time.Now().After(deadline) {
			t.Fatalf("the check guard was not released: %v", err)
		}
		time.Sleep(time.Millisecond)
	}
	f.Close()
	if k.has("demo") {
		t.Fatal("the cleanup ended with the namespace still there")
	}
	l.Life.Wait()
}
