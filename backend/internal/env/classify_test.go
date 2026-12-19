package env

import (
	"context"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"testing"
	"time"

	"github.com/theomerkaratas/kubedrill/backend/internal/paths"
)

// questionsRoot makes a questions volume with one scenario per entry of setups (id -> setup.sh, nil for none).
func questionsRoot(t *testing.T, setups map[string]*string) string {
	t.Helper()
	root := t.TempDir()
	var index []string
	for id, body := range setups {
		index = append(index, `{"id":"`+id+`","exam":"ckad"}`)
		dir := filepath.Join(root, "ckad", "pods", id)
		if err := os.MkdirAll(dir, 0o755); err != nil {
			t.Fatal(err)
		}
		if body != nil {
			if err := os.WriteFile(filepath.Join(dir, "setup.sh"), []byte(*body), 0o644); err != nil {
				t.Fatal(err)
			}
		}
	}
	if err := os.WriteFile(filepath.Join(root, "index.json"), []byte("["+strings.Join(index, ",")+"]"), 0o644); err != nil {
		t.Fatal(err)
	}
	return root
}

func newClassifying(root string) *Env {
	return New(context.Background(), Config{Questions: root}, nil, func(string) {})
}

func TestSetupParallelSafe(t *testing.T) {
	safe, node, empty := head+"kubectl -n demo create deployment web --image=nginx\n", head+"on \"$WORKER\" 'reboot'\n", ""
	root := questionsRoot(t, map[string]*string{"pods-01-safe": &safe, "pods-02-node": &node, "pods-03-empty": &empty, "pods-04-none": nil})
	e := newClassifying(root)

	if ok, reason := e.SetupParallelSafe("pods-01-safe"); !ok || reason != "" {
		t.Errorf("a namespaced setup: %v %q", ok, reason)
	}
	for _, id := range []string{"pods-02-node", "pods-03-empty", "pods-04-none", "pods-99-unknown", "not an id"} {
		if ok, reason := e.SetupParallelSafe(id); ok || reason == "" {
			t.Errorf("%s must not be safe, and say why: %v %q", id, ok, reason)
		}
	}
	if _, reason := e.SetupParallelSafe("pods-02-node"); !strings.Contains(reason, "on") {
		t.Errorf("the reason should name the command: %q", reason)
	}
	// The hook the lifecycle uses is the same answer.
	if ok, _ := e.Life.SetupParallelSafe("pods-01-safe"); !ok {
		t.Error("the lifecycle does not see the classification")
	}
	// A lifecycle without the hook knows nothing, so nothing is safe.
	if ok, reason := NewLifecycle(context.Background(), Hooks{}, Options{}).SetupParallelSafe("pods-01-safe"); ok || reason == "" {
		t.Errorf("no classifier: %v %q", ok, reason)
	}
}

func TestSetupParallelSafeIsCachedUntilTheScriptChanges(t *testing.T) {
	safe := head + "kubectl -n demo get pods\n"
	root := questionsRoot(t, map[string]*string{"pods-01-x": &safe})
	e := newClassifying(root)
	script := paths.QuestionFile(root, "pods-01-x", "setup.sh")

	if ok, _ := e.SetupParallelSafe("pods-01-x"); !ok {
		t.Fatal("not safe")
	}
	// Same size and mtime: the cached answer is used, whatever the file says now.
	info, _ := os.Stat(script)
	swapped := strings.Replace(safe, "kubectl", "on node", 1)[:len(safe)]
	if err := os.WriteFile(script, []byte(swapped), 0o644); err != nil {
		t.Fatal(err)
	}
	os.Chtimes(script, info.ModTime(), info.ModTime())
	if ok, _ := e.SetupParallelSafe("pods-01-x"); !ok {
		t.Error("the cache was not used")
	}
	// A different mtime: asked again.
	later := info.ModTime().Add(time.Hour)
	os.Chtimes(script, later, later)
	if ok, reason := e.SetupParallelSafe("pods-01-x"); ok || reason == "" {
		t.Errorf("an edited setup must be looked at again: %v %q", ok, reason)
	}
}

// Classifies every scenario the repository ships and prints the two lists (go test -run TestRepositoryScenarios -v).
// It fails only when something can't be classified at all, never on what the answer is.
func TestRepositoryScenarios(t *testing.T) {
	root, err := filepath.Abs("../../../questions")
	if err != nil {
		t.Fatal(err)
	}
	index := paths.ReadIndex(root)
	if len(index) == 0 {
		t.Fatal("no questions in index.json")
	}
	e := newClassifying(root)
	var safe, unsafe []string
	for n, q := range index {
		ok, reason := e.SetupParallelSafe(q.ID)
		if ok != (reason == "") {
			t.Errorf("%s: safe=%v with reason %q", q.ID, ok, reason)
		}
		if n%25 == 0 { // the second look is for the cache; every one of them would only slow this down
			if again, _ := e.SetupParallelSafe(q.ID); again != ok {
				t.Errorf("%s: the cached answer differs", q.ID)
			}
		}
		if ok {
			safe = append(safe, q.ID)
		} else {
			unsafe = append(unsafe, q.ID+": "+reason)
		}
	}
	sort.Strings(safe)
	sort.Strings(unsafe)
	t.Logf("%d scenarios: %d parallel safe, %d not", len(index), len(safe), len(unsafe))
	t.Logf("PARALLEL SAFE (%d):\n%s", len(safe), strings.Join(safe, "\n"))
	t.Logf("NOT PARALLEL SAFE (%d):\n%s", len(unsafe), strings.Join(unsafe, "\n"))
}

func TestFootprintVerdict(t *testing.T) {
	ns := "source /questions/_shared/exam.sh\nfresh_ns demo\n"
	for name, script := range map[string]string{
		"objects in its own namespace":     ns + "kubectl -n demo create deployment web --image=nginx\n",
		"a manifest with its namespace":    ns + "kubectl apply -f - <<'YAML'\nkind: Pod\nmetadata: {name: a, namespace: demo}\nYAML\n",
		"a label on its own namespace":     ns + "kubectl label namespace demo team=a\n",
		"deleting its own namespace":       ns + "kubectl delete namespace demo --ignore-not-found\n",
		"reading without a namespace":      ns + "kubectl get nodes\n",
		"a file under /course":             ns + "fresh_dir /course/x\nput /course/x/a <<'EOF'\nnamespace: demo\nEOF\n",
		"a second namespace of its own":    "source /questions/_shared/exam.sh\nfresh_ns a\nfresh_ns b\nkubectl -n b get pods\n",
		"--namespace=":                     ns + "kubectl --namespace=demo run x --image=nginx\n",
		"a rollout status":                 ns + "kubectl rollout status deployment/web\n",
		"a rollout restart in its own":     ns + "kubectl -n demo rollout restart deployment/web\n",
		"several namespaces of its own":    "source /questions/_shared/exam.sh\nfresh_ns a\nfresh_ns b\nkubectl delete namespace a b\nkubectl delete ns/a\n",
		"a label with several keys":        ns + "kubectl label namespace demo a=b c-\n",
		"every document with a namespace":  ns + "kubectl apply -f - <<'YAML'\nkind: Pod\nmetadata:\n  name: a\n  namespace: demo\n---\nkind: Service\nmetadata:\n  namespace: demo # here\n  name: b\nspec:\n  type: ClusterIP\nYAML\n",
		"a document with a leading ---":    ns + "kubectl apply -f - <<'YAML'\n---\nkind: Pod\nmetadata: {name: a, namespace: demo}\nYAML\n",
		"a quoted namespace in a manifest": ns + "kubectl apply -f - <<'YAML'\nmetadata:\n  namespace: \"demo\"\nYAML\n",
	} {
		if reason := footprintVerdict(script); reason != "" {
			t.Errorf("%s should be fine: %s", name, reason)
		}
	}
	for name, script := range map[string]string{
		"a namespace it did not make":      ns + "kubectl -n other get pods\nkubectl -n other delete pod x\n",
		"no namespace at all":              ns + "kubectl create deployment web --image=nginx\n",
		"a manifest without a namespace":   ns + "kubectl apply -f - <<'YAML'\nkind: Pod\nYAML\n",
		"a manifest for another namespace": ns + "kubectl apply -f - <<'YAML'\nmetadata: {namespace: other}\nYAML\n",
		"a persistent volume":              ns + "kubectl apply -f - <<'YAML'\nkind: PersistentVolume\nmetadata: {name: pv}\nYAML\n",
		"deleting a persistent volume":     ns + "kubectl delete pv old --ignore-not-found\n",
		"a storage class":                  ns + "kubectl delete storageclass fast\n",
		"a cluster role":                   ns + "kubectl create clusterrole r --verb=get --resource=pods\n",
		"all namespaces":                   ns + "kubectl delete pods --all -A\n",
		"a Namespace object":               ns + "kubectl apply -f - <<'YAML'\nkind: Namespace\nmetadata: {name: x}\nYAML\n",
		"a namespace made by kubectl":      ns + "kubectl create namespace extra\n",
		"another namespace's label":        ns + "kubectl label namespace other a=b\n",
		"a kubeconfig change":              ns + "kubectl config set-context --current --namespace=demo\n",
		"a file that names another one":    ns + "put /course/x <<'EOF'\nnamespace: other\nEOF\n",
		"a variable as namespace":          ns + "kubectl -n $NS get pods\n",
		"helm uninstall":                   ns + "helm uninstall web\n",
		"helm uninstall in its namespace":  ns + "helm uninstall web -n demo\n",
		"a rollout restart":                ns + "kubectl rollout restart deployment/web\n",
		"a rollout undo":                   ns + "kubectl rollout undo deployment/web\n",
		"a second namespace to delete":     ns + "kubectl delete namespace demo other\n",
		"a namespace as ns/name":           ns + "kubectl delete ns/other\n",
		"a namespace as namespace/name":    ns + "kubectl delete namespace/other\n",
		"a namespace in a list":            ns + "kubectl delete namespace demo,other\n",
		"every namespace":                  ns + "kubectl delete namespace --all\n",
		"namespaces by selector":           ns + "kubectl label namespace -l team=a env=x\n",
		"namespaces by long selector":      ns + "kubectl delete ns --selector=team=a\n",
		"namespaces without a name":        ns + "kubectl label namespace team=a\n",
		"a label on another namespace too": ns + "kubectl label namespace demo other team=a\n",
		"a second document without one":    ns + "kubectl apply -f - <<'YAML'\nkind: Pod\nmetadata:\n  name: a\n  namespace: demo\n---\nkind: Pod\nmetadata:\n  name: b\nYAML\n",
		"a second document elsewhere":      ns + "kubectl apply -f - <<'YAML'\nkind: Pod\nmetadata:\n  name: a\n  namespace: demo\n---\nkind: Pod\nmetadata:\n  name: b\n  namespace: other\nYAML\n",
		"a namespace only in a subject":    ns + "kubectl apply -f - <<'YAML'\nkind: RoleBinding\nmetadata:\n  name: a\nsubjects:\n- kind: ServiceAccount\n  name: x\n  namespace: demo\nYAML\n",
		"a namespace only in the spec":     ns + "kubectl apply -f - <<'YAML'\nkind: Pod\nmetadata:\n  name: a\nspec:\n  namespace: demo\nYAML\n",
		"a list of objects":                ns + "kubectl apply -f - <<'YAML'\nkind: List\nmetadata: {namespace: demo}\nitems:\n- kind: Pod\n  metadata: {name: a}\nYAML\n",
		"an empty manifest":                ns + "kubectl apply -f - <<'YAML'\n# nothing\nYAML\n",
	} {
		if footprintVerdict(script) == "" {
			t.Errorf("%s must not be safe", name)
		}
	}
}

// learn.sh only defines functions, so the classifier accepts it. The batching of exam setups does not:
// it keeps the narrower rule it always had.
func TestLearnSourceIsAcceptedOnlyByTheClassifier(t *testing.T) {
	learn := "source /questions/_shared/learn.sh\nfresh_ns demo\nkubectl -n demo create deployment web --image=nginx\n"
	if ParallelSafe(learn) {
		t.Error("ParallelSafe, which batches exam setups, must not change")
	}
	root := questionsRoot(t, map[string]*string{"pods-01-learn": &learn})
	if ok, reason := newClassifying(root).SetupParallelSafe("pods-01-learn"); !ok {
		t.Errorf("a learn.sh setup in its own namespace should be safe: %s", reason)
	}
	for name, script := range map[string]string{
		"a helper":     "source /questions/_shared/learn.sh\nfresh_ns demo\ngateway_crds\n",
		"another file": "source /questions/_shared/learn.sh\nsource /questions/_shared/nodes.sh\nfresh_ns demo\n",
		"a lookalike":  "source /questions/_shared/learn.sh.bak\nfresh_ns demo\n",
	} {
		if parallelVerdict(script, safeCommandOrLearn) == "" && footprintVerdict(script) == "" {
			t.Errorf("%s must not be safe", name)
		}
	}
}
