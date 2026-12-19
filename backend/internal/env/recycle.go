package env

import (
	"context"
	"fmt"
	"os"
	"regexp"
	"slices"
	"strings"
	"time"

	"github.com/theomerkaratas/kubedrill/backend/internal/paths"
)

// Keeping the cluster when a scenario is left.
//
// Leaving a scenario used to delete the cluster and create another. If the scenario is one of those
// whose setup is recognised as creating only things of its own (ParallelSafe), the cluster is kept
// instead and what was added since the scenario's setup began is taken away again.
//
// ParallelSafe only reads the setup script. What the person does in the terminal is not covered by
// it, so the cleanup does not trust it: it compares the cluster with a snapshot taken right before
// the setup ran, removes what is new, and gives up (the cluster is replaced as before) as soon as
// anything does not add up: something of the snapshot is gone, a node was changed, a deletion does
// not finish.
//
// What the snapshot holds, and so what is cleaned:
//   - namespaces, and everything in the ones that are new
//   - cluster-scoped objects of the kinds listed below
//   - the common objects in the default namespace
//   - the directories under /course
//   - the taints, labels and cordon state of the nodes (only compared: reset_nodes resets them)
//
// What it does not hold: changes to objects that were there already (kube-system, the nodes' own
// annotations), and files on the nodes other than /course. A scenario that mentions kube-system or
// hostPath is not kept for that reason.

// How many times in a row a cluster is kept. After that the next scenario gets a new one, so that
// whatever the cleanup does not see cannot add up for ever.
const maxReuse = 10

// The kinds that are listed for the cleanup. All of them exist in every cluster the lab supports; a
// kind that doesn't would make the snapshot fail, which only means the cluster is replaced.
const (
	clusterKinds = "namespaces,persistentvolumes,storageclasses,clusterroles,clusterrolebindings,priorityclasses," +
		"runtimeclasses,ingressclasses,validatingwebhookconfigurations,mutatingwebhookconfigurations,customresourcedefinitions"
	defaultKinds = "pods,services,deployments,replicasets,statefulsets,daemonsets,jobs,cronjobs,configmaps,secrets," +
		"serviceaccounts,persistentvolumeclaims,ingresses,networkpolicies,roles,rolebindings,resourcequotas," +
		"limitranges,poddisruptionbudgets,horizontalpodautoscalers"
)

// Prints the snapshot: one "Kind <tab> namespace <tab> name" line per object, then the nodes, then /course.
const snapshotScript = `
export KUBECONFIG=/etc/kubernetes/admin.conf
rows='{range .items[*]}{.kind}{"\t"}{.metadata.namespace}{"\t"}{.metadata.name}{"\n"}{end}'
echo '#objects'
kubectl --request-timeout=30s get ` + clusterKinds + ` -o jsonpath="$rows" 2>/dev/null || exit 1
kubectl --request-timeout=30s get ` + defaultKinds + ` -n default -o jsonpath="$rows" 2>/dev/null || exit 1
echo '#nodes'
kubectl --request-timeout=30s get nodes -o go-template='{{range .items}}{{.metadata.name}} {{.spec.unschedulable}} {{.spec.taints}} {{.metadata.labels}}{{"\n"}}{{end}}' 2>/dev/null || exit 1
echo '#course'
ls -1 /course 2>/dev/null
echo '#end'
`

// Things that make a scenario's cleanup unreliable, wherever they appear in its files.
var keepOutOfReuse = regexp.MustCompile(`kube-system|hostPath`)

// A directory name that is safe to hand to rm.
var courseName = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9._-]*$`)

type object struct{ kind, namespace, name string }

func (o object) String() string {
	if o.namespace == "" {
		return o.kind + "/" + o.name
	}
	return o.kind + "/" + o.name + " in " + o.namespace
}

// snapshot is what the cluster held at one moment, as far as the cleanup looks.
type snapshot struct {
	objects map[object]bool
	nodes   []string // sorted lines
	course  map[string]bool
}

// parseSnapshot reads the output of snapshotScript. ok is false if it is incomplete.
func parseSnapshot(out string) (snap snapshot, ok bool) {
	snap = snapshot{objects: map[object]bool{}, course: map[string]bool{}}
	section, ended := "", false
	for _, line := range strings.Split(out, "\n") {
		line = strings.TrimRight(line, "\r")
		switch line {
		case "#objects", "#nodes", "#course":
			section = line
			continue
		case "#end":
			ended = true
			continue
		}
		switch section {
		case "#objects":
			f := strings.Split(line, "\t")
			if len(f) != 3 || f[0] == "" || f[2] == "" {
				continue
			}
			// The system keeps creating and renewing its own, so they are neither compared nor removed.
			if !strings.HasPrefix(f[2], "system:") {
				snap.objects[object{f[0], f[1], f[2]}] = true
			}
		case "#nodes":
			if line != "" {
				snap.nodes = append(snap.nodes, line)
			}
		case "#course":
			if line != "" {
				snap.course[line] = true
			}
		}
	}
	slices.Sort(snap.nodes)
	return snap, ended && section == "#course" && len(snap.objects) > 0 && len(snap.nodes) > 0
}

// cleanup is what has to go to get from the snapshot back to a cluster that looks like the one before it.
type cleanup struct {
	namespaces []string
	cluster    []object // cluster-scoped, outside the namespaces above
	inDefault  []object
	course     []string
}

func (c cleanup) empty() bool {
	return len(c.namespaces)+len(c.cluster)+len(c.inDefault)+len(c.course) == 0
}

// planCleanup says what is new in now compared to before, and whether before is still all there
// (missing is what is gone from it, which a cleanup cannot bring back).
func planCleanup(before, now snapshot) (c cleanup, missing []string) {
	for o := range now.objects {
		if before.objects[o] {
			continue
		}
		switch {
		case o.kind == "Namespace":
			c.namespaces = append(c.namespaces, o.name)
		case o.namespace == "":
			c.cluster = append(c.cluster, o)
		default:
			c.inDefault = append(c.inDefault, o)
		}
	}
	for o := range before.objects {
		if !now.objects[o] {
			missing = append(missing, o.String())
		}
	}
	for name := range now.course {
		if !before.course[name] {
			c.course = append(c.course, name)
		}
	}
	slices.Sort(c.namespaces)
	slices.Sort(c.course)
	slices.Sort(missing)
	byName := func(a, b object) int { return strings.Compare(a.String(), b.String()) }
	slices.SortFunc(c.cluster, byName)
	slices.SortFunc(c.inDefault, byName)
	return c, missing
}

// reusable says whether the cluster may be kept after the scenario qid is left.
func (e *Env) reusable(qid string) bool {
	setup := paths.QuestionFile(e.cfg.Questions, qid, "setup.sh")
	if setup == "" {
		return false
	}
	for _, name := range []string{"setup.sh", "check.sh", "question.md"} {
		path := paths.QuestionFile(e.cfg.Questions, qid, name)
		if path == "" {
			continue
		}
		body, err := os.ReadFile(path)
		if err != nil || keepOutOfReuse.Match(body) || (name == "setup.sh" && !ParallelSafe(string(body))) {
			return false
		}
	}
	return true
}

func (e *Env) takeSnapshot(ctx context.Context) (snapshot, bool) {
	code, out := e.run(ctx, 90*time.Second, nil, "docker", "exec", e.controlPlane(), "bash", "-c", snapshotScript)
	if code != 0 {
		return snapshot{}, false
	}
	return parseSnapshot(out)
}

// Bookkeeping. All of it is touched only by what holds the operation lock: a setup, the cleanup, and
// whatever creates or deletes the cluster.

// freshCluster says that the cluster has just been created, so nothing of anyone's is in it.
func (e *Env) freshCluster() {
	e.pristine, e.before, e.reused = true, nil, 0
}

// unknownCluster says that the cluster holds things nobody can account for.
func (e *Env) unknownCluster() {
	e.pristine, e.before = false, nil
}

// noteSetup is called before the setup of qid runs, once the nodes are reset. It decides what the
// cluster will be compared with when the scenario is left.
func (e *Env) noteSetup(ctx context.Context, qid string) {
	switch {
	case !e.reusable(qid):
		e.unknownCluster()
	case e.pristine:
		snap, ok := e.takeSnapshot(ctx)
		e.pristine = false
		if ok {
			e.before = &snap
		} else {
			e.before = nil
		}
	}
	// Otherwise something ran here before and the snapshot of its start (if there is one) still stands.
	// Running the same scenario again, or another one that is as clean, doesn't change that.
}

// recycle cleans the cluster of what the scenarios since the snapshot left in it. true: it can be used again.
func (e *Env) recycle(ctx context.Context, interrupted func() bool) bool {
	before := e.before
	e.unknownCluster() // until it is known to be clean again
	if before == nil || e.reused >= maxReuse {
		return false
	}
	fail := func(format string, args ...any) bool {
		e.Life.Step("The cluster can't be kept: " + fmt.Sprintf(format, args...))
		return false
	}

	if code, out := e.run(ctx, 120*time.Second, nil, "bash", "-c", resetNodes); code != 0 {
		return fail("resetting the nodes failed (%d): %.200s", code, out)
	}
	now, ok := e.takeSnapshot(ctx)
	if !ok {
		return fail("could not look at it")
	}
	if !slices.Equal(before.nodes, now.nodes) {
		return fail("a node was changed")
	}
	todo, missing := planCleanup(*before, now)
	if len(missing) > 0 {
		return fail("%s was removed", missing[0])
	}
	if !e.remove(ctx, todo) {
		return fail("removing what was added did not work")
	}

	// Nobody is waiting: wait for the deletions to finish, so the cluster is paused clean. If somebody
	// comes, they go on at once. Their setup deletes what is left of its own namespace anyway.
	deadline := time.Now().Add(e.cfg.RecycleTimeout)
	for !todo.empty() {
		if interrupted() {
			break
		}
		if time.Now().After(deadline) {
			return fail("it did not finish deleting")
		}
		select {
		case <-time.After(e.cfg.APIPollGap):
		case <-ctx.Done():
			return false
		}
		now, ok = e.takeSnapshot(ctx)
		if !ok {
			return fail("could not look at it")
		}
		if todo, missing = planCleanup(*before, now); len(missing) > 0 {
			return fail("%s was removed", missing[0])
		}
	}
	e.pristine, e.before = true, nil
	e.reused++
	e.Life.Step("Kept the cluster and cleaned it")
	return true
}

// remove asks for what is in c to be deleted, without waiting for it to be gone.
func (e *Env) remove(ctx context.Context, c cleanup) bool {
	if len(c.namespaces) > 0 {
		args := append([]string{"delete", "namespace"}, c.namespaces...)
		if code, _ := e.kubectl(ctx, 120*time.Second, append(args, "--ignore-not-found", "--wait=false")...); code != 0 {
			return false
		}
	}
	for _, group := range []struct {
		namespace string
		objects   []object
	}{{"", c.cluster}, {"default", c.inDefault}} {
		if len(group.objects) == 0 {
			continue
		}
		args := []string{"delete"}
		if group.namespace != "" {
			args = append(args, "-n", group.namespace)
		}
		for _, o := range group.objects {
			args = append(args, strings.ToLower(o.kind)+"/"+o.name)
		}
		if code, _ := e.kubectl(ctx, 120*time.Second, append(args, "--ignore-not-found", "--wait=false")...); code != 0 {
			return false
		}
	}
	for _, name := range c.course {
		if !courseName.MatchString(name) {
			return false
		}
		if code, _ := e.run(ctx, 60*time.Second, nil, "docker", "exec", e.controlPlane(), "rm", "-rf", "--", "/course/"+name); code != 0 {
			return false
		}
	}
	return true
}
