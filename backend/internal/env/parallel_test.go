package env

import (
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"testing"
)

const head = "source /questions/_shared/exam.sh\nfresh_ns demo\n"

func TestParallelSafe(t *testing.T) {
	for name, script := range map[string]string{
		"a namespace with objects in it": head + "kubectl -n demo create deployment web --image=nginx\n",
		"manifests and course files": head + "kubectl apply -f - <<'YAML'\nkind: Pod\nYAML\n" +
			"fresh_dir /course/x\nput /course/x/a <<'EOF'\na; b && c\nEOF\n",
		"a double-quoted heredoc": head + "put /course/x <<\"EOF\"\nhello\nEOF\n",
		"line continuations":      head + "kubectl -n demo create deployment web \\\n  --image=nginx\n",
	} {
		if !ParallelSafe(script) {
			t.Errorf("%s should run in parallel", name)
		}
	}
	for name, script := range map[string]string{
		"a command on a node":     head + "on \"$WORKER\" 'systemctl stop kubelet'\n",
		"a node shell":            head + "node_sh <<'EOF'\nls\nEOF\n",
		"cordon":                  head + "kubectl cordon cka-worker",
		"taint":                   head + "kubectl taint node cka-worker a=b:NoExecute",
		"label node":              head + "kubectl label node cka-worker disk=ssd",
		"a CRD":                   head + "kubectl apply -f - <<'YAML'\nkind: CustomResourceDefinition\nYAML\n",
		"a webhook":               head + "kubectl apply -f - <<'YAML'\nkind: ValidatingWebhookConfiguration\nYAML\n",
		"a Node":                  head + "kubectl apply -f - <<'YAML'\nkind: Node\nYAML\n",
		"kube-system":             head + "kubectl -n kube-system delete pod x",
		"a helper":                head + "gateway_crds",
		"sleep":                   head + "sleep 5",
		"a loop":                  head + "for i in 1 2; do\nkubectl get ns\ndone",
		"a second command":        head + "kubectl get ns; reboot",
		"a pipe":                  head + "kubectl get ns | head",
		"another sourced file":    "source /questions/_shared/nodes.sh\nfresh_ns a",
		"an empty script":         "",
		"an unterminated heredoc": head + "put /course/x <<'EOF'\nabc\n",
		"a default storage class": head + "kubectl apply -f - <<'YAML'\nmetadata:\n  annotations:\n    storageclass.kubernetes.io/is-default-class: \"true\"\nYAML\n",
	} {
		if ParallelSafe(script) {
			t.Errorf("%s must run by itself", name)
		}
	}
}

// The exam simulators the lab ships: which of their setups overlap is a decision about their content.
func TestExam8(t *testing.T) {
	setups, _ := filepath.Glob("../../../questions/cka/exams/cka-sim-h/*/setup.sh")
	sort.Strings(setups)
	unsafe := map[int]bool{}
	for _, p := range setups {
		data, err := os.ReadFile(p)
		if err != nil {
			t.Fatal(err)
		}
		if !ParallelSafe(string(data)) {
			n, _ := strconv.Atoi(strings.Split(filepath.Base(filepath.Dir(p)), "-")[3])
			unsafe[n] = true
		}
	}
	if len(setups) != 17 {
		t.Fatalf("%d setups", len(setups))
	}
	if !unsafe[3] || !unsafe[6] || !unsafe[9] || len(unsafe) > 5 {
		t.Fatalf("unsafe setups: %v", unsafe)
	}
}
