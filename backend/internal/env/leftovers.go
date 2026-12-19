package env

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"path"
	"regexp"
	"sort"
	"strings"
	"time"

	"github.com/theomerkaratas/kubedrill/backend/internal/textutil"
)

// What a scenario's setup created, found again in a live cluster so it can be removed without
// deleting the cluster.
//
// lib.sh marks what a setup creates while it runs (see kd_own and kd_record there):
//   - Kubernetes objects get the label kubedrill.io/scenario=<id>, and are also listed
//   - the rest (directories and files under /course on the control plane) is only listed, in
//     FootprintDir/<id>, one "<kind> <name>" per line.
//
// Both are looked at, because neither is complete: a label can't hold an id longer than 63 characters,
// and a list written by a setup that was killed halfway misses what came after.
const (
	// ScenarioLabel is on the objects a scenario created.
	ScenarioLabel = "kubedrill.io/scenario"
	// FootprintDir is where the control plane keeps the lists. Keep it as KD_FOOTPRINT in lib.sh.
	FootprintDir = "/var/lib/kubedrill/footprint"
	// CourseDir is the only place files are ever removed from.
	CourseDir = "/course"
)

// ClusterObject is something that belongs to no namespace, so deleting the namespaces leaves it behind.
type ClusterObject struct {
	Kind string // as the API names it: PersistentVolume, ClusterRole, ...
	Name string
}

func (o ClusterObject) String() string { return strings.ToLower(o.Kind) + "/" + o.Name }

// Leftovers is what a scenario created and the cluster still has.
type Leftovers struct {
	Namespaces []string
	Paths      []string // files and directories under /course on the control plane
	Cluster    []ClusterObject
}

// Empty says whether there is nothing to remove.
func (l Leftovers) Empty() bool {
	return len(l.Namespaces) == 0 && len(l.Paths) == 0 && len(l.Cluster) == 0
}

// clusterKinds are the kinds of cluster-scoped objects that are looked for and removed, by the
// name kubectl knows them with. Anything else is left alone, whatever a list says.
var clusterKinds = []string{"persistentvolumes", "storageclasses", "priorityclasses", "clusterroles",
	"clusterrolebindings", "ingressclasses", "runtimeclasses"}

// kindOf maps the words a list may use (kubectl's own names) to the kind of the API.
var kindOf = map[string]string{
	"namespace": "Namespace", "namespaces": "Namespace", "ns": "Namespace",
	"persistentvolume": "PersistentVolume", "persistentvolumes": "PersistentVolume", "pv": "PersistentVolume",
	"storageclass": "StorageClass", "storageclasses": "StorageClass", "sc": "StorageClass",
	"priorityclass": "PriorityClass", "priorityclasses": "PriorityClass", "pc": "PriorityClass",
	"clusterrole": "ClusterRole", "clusterroles": "ClusterRole",
	"clusterrolebinding": "ClusterRoleBinding", "clusterrolebindings": "ClusterRoleBinding",
	"ingressclass": "IngressClass", "ingressclasses": "IngressClass",
	"runtimeclass": "RuntimeClass", "runtimeclasses": "RuntimeClass",
}

var (
	scenarioID  = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9_-]*$`)
	objectName  = regexp.MustCompile(`^[a-z0-9]([-a-z0-9.]*[a-z0-9])?$`)
	coursePath  = regexp.MustCompile(`^/course/[A-Za-z0-9._/-]+$`)
	protectedNS = regexp.MustCompile(`^(default|kube-.*|local-path-storage)$`)
)

// validPath is true for a path that may be removed: below /course, nothing odd in it, no way up.
func validPath(p string) bool {
	return coursePath.MatchString(p) && path.Clean(p) == p && !strings.Contains(p, "..")
}

func validNamespace(n string) bool { return objectName.MatchString(n) && !protectedNS.MatchString(n) }

// Leftovers finds what the scenario qid created and the cluster still has. It changes nothing.
func (e *Env) Leftovers(ctx context.Context, qid string) (Leftovers, error) {
	found, _, err := e.leftovers(ctx, qid)
	return found, err
}

// leftovers is Leftovers, and says whether the control plane has a list for the scenario at all.
func (e *Env) leftovers(ctx context.Context, qid string) (found Leftovers, listed bool, err error) {
	if !scenarioID.MatchString(qid) {
		return found, false, fmt.Errorf("%q is not a scenario id", qid)
	}
	declared, err := e.declared(ctx, qid)
	if err != nil {
		return found, false, err
	}
	code, out := e.kubectl(ctx, 90*time.Second, "get", "namespaces,"+strings.Join(clusterKinds, ","),
		"--show-managed-fields=false", "-o", "json")
	if code != 0 {
		return found, declared.listed, fmt.Errorf("could not list the cluster's objects: %s", textutil.Tail(out, 300))
	}
	var list struct {
		Items []struct {
			Kind     string `json:"kind"`
			Metadata struct {
				Name   string            `json:"name"`
				Labels map[string]string `json:"labels"`
			} `json:"metadata"`
			Spec struct {
				ClaimRef *struct {
					Namespace string `json:"namespace"`
				} `json:"claimRef"`
			} `json:"spec"`
		} `json:"items"`
	}
	if err := json.Unmarshal([]byte(out), &list); err != nil {
		return found, declared.listed, fmt.Errorf("could not read the cluster's objects: %v", err)
	}

	// Ours: labelled with the id, or listed and not labelled for another scenario, which has since made
	// an object of the same name.
	ours := func(kind, name string, labels map[string]string) bool {
		if owner, ok := labels[ScenarioLabel]; ok && owner != "" {
			return owner == qid
		}
		return declared.objects[kind+"/"+name]
	}
	inNamespaces := map[string]bool{}
	for _, item := range list.Items {
		name := item.Metadata.Name
		if item.Kind == "Namespace" && validNamespace(name) && ours(item.Kind, name, item.Metadata.Labels) {
			found.Namespaces = append(found.Namespaces, name)
			inNamespaces[name] = true
		}
	}
	for _, item := range list.Items {
		name := item.Metadata.Name
		if item.Kind == "Namespace" || !objectName.MatchString(name) || !isClusterKind(item.Kind) {
			continue
		}
		// Besides its own, a volume that a claim of the scenario's namespaces left behind.
		claimed := item.Spec.ClaimRef != nil && inNamespaces[item.Spec.ClaimRef.Namespace]
		if ours(item.Kind, name, item.Metadata.Labels) || (claimed && item.Metadata.Labels[ScenarioLabel] == "") {
			found.Cluster = append(found.Cluster, ClusterObject{item.Kind, name})
		}
	}
	found.Paths = declared.paths
	sort.Strings(found.Namespaces)
	sort.Slice(found.Cluster, func(i, j int) bool { return found.Cluster[i].String() < found.Cluster[j].String() })
	return found, declared.listed, nil
}

func isClusterKind(kind string) bool {
	for _, k := range clusterKinds {
		if kindOf[k] == kind {
			return true
		}
	}
	return false
}

// declaredList is what the control plane's list for a scenario says.
type declaredList struct {
	objects map[string]bool // "Kind/name"
	paths   []string
	listed  bool // there is a list: whatever the setup recorded, it recorded something
}

// declared reads the list. A missing list is an empty one; lines that are not understood are skipped.
func (e *Env) declared(ctx context.Context, qid string) (declaredList, error) {
	d := declaredList{objects: map[string]bool{}}
	code, out := e.run(ctx, 30*time.Second, nil, "docker", "exec", e.controlPlane(), "sh", "-c",
		`if [ -f "$1" ]; then cat "$1"; fi`, "kd", path.Join(FootprintDir, qid))
	if code != 0 {
		return d, fmt.Errorf("could not read what %s created: %s", qid, textutil.Tail(out, 300))
	}
	// A setup that recorded anything leaves a list with at least a line in it.
	d.listed = strings.TrimSpace(out) != ""
	seen := map[string]bool{}
	for _, line := range strings.Split(out, "\n") {
		word, rest, ok := strings.Cut(strings.TrimSpace(line), " ")
		if !ok {
			continue
		}
		switch word {
		case "dir", "file":
			if validPath(rest) && !seen[rest] {
				seen[rest] = true
				d.paths = append(d.paths, rest)
			}
		default:
			if kind := kindOf[strings.ToLower(word)]; kind != "" && objectName.MatchString(rest) {
				d.objects[kind+"/"+rest] = true
			}
		}
	}
	sort.Strings(d.paths)
	return d, nil
}

// RemoveLeftovers removes what Leftovers found, without waiting for anything to be gone: first the
// namespaces, then the files, then what belongs to no namespace. A step that fails does not stop the
// others. Its list is forgotten only if everything went well, so a later try still knows what to remove.
// Whatever it is given, it never touches system namespaces, objects of a kind it does not know, or
// files outside /course.
func (e *Env) RemoveLeftovers(ctx context.Context, qid string, l Leftovers) error {
	return e.removeLeftovers(ctx, qid, l, true)
}

// pruneParents removes the directories above each path that are empty, up to /course, which stays. rmdir does
// not remove a directory that has something in it (another scenario's files, the learner's), and the first
// directory it can't remove ends the climb.
const pruneParents = `for p in "$@"; do d=$(dirname "$p"); while [ "$d" != /course ] && [ "$d" != / ] && [ "$d" != . ] && rmdir -- "$d" 2>/dev/null; do d=$(dirname "$d"); done; done`

// removeLeftovers is RemoveLeftovers, which forgets the list when forget is true and everything went well.
func (e *Env) removeLeftovers(ctx context.Context, qid string, l Leftovers, forget bool) error {
	if !scenarioID.MatchString(qid) {
		return fmt.Errorf("%q is not a scenario id", qid)
	}
	var errs []error
	fail := func(what, out string) { errs = append(errs, fmt.Errorf("%s: %s", what, textutil.Tail(out, 300))) }

	var namespaces []string
	for _, n := range l.Namespaces {
		if validNamespace(n) {
			namespaces = append(namespaces, n)
		} else {
			errs = append(errs, fmt.Errorf("not removing the namespace %q", n))
		}
	}
	if len(namespaces) > 0 {
		args := append([]string{"delete", "namespace"}, namespaces...)
		if code, out := e.kubectl(ctx, 120*time.Second, append(args, "--wait=false", "--ignore-not-found")...); code != 0 {
			fail("deleting the namespaces", out)
		}
	}

	var paths []string
	for _, p := range l.Paths {
		if validPath(p) {
			paths = append(paths, p)
		} else {
			errs = append(errs, fmt.Errorf("not removing the path %q", p))
		}
	}
	if len(paths) > 0 {
		args := append([]string{"exec", e.controlPlane(), "rm", "-rf", "--"}, paths...)
		if code, out := e.run(ctx, 60*time.Second, nil, "docker", args...); code != 0 {
			fail("removing the files", out)
		} else {
			// mkdir -p, which setups use through fresh_dir and put, made the directories above them as well.
			// What it left is empty directories, and nothing says they are anyone's but the scenarios'.
			e.run(ctx, 30*time.Second, nil, "docker", append([]string{"exec", e.controlPlane(), "sh", "-c", pruneParents, "kd"}, paths...)...)
		}
	}

	byKind := map[string][]string{}
	for _, o := range l.Cluster {
		if isClusterKind(o.Kind) && objectName.MatchString(o.Name) {
			byKind[o.Kind] = append(byKind[o.Kind], o.Name)
		} else {
			errs = append(errs, fmt.Errorf("not removing %q", o.String()))
		}
	}
	kinds := make([]string, 0, len(byKind))
	for kind := range byKind {
		kinds = append(kinds, kind)
	}
	sort.Strings(kinds)
	for _, kind := range kinds {
		args := append([]string{"delete", strings.ToLower(kind)}, byKind[kind]...)
		if code, out := e.kubectl(ctx, 120*time.Second, append(args, "--wait=false", "--ignore-not-found")...); code != 0 {
			fail("deleting the "+strings.ToLower(kind)+" objects", out)
		}
	}

	if len(errs) == 0 && forget {
		if err := e.forgetList(ctx, qid); err != nil {
			errs = append(errs, err)
		}
	}
	return errors.Join(errs...)
}

// forgetList removes the control plane's list of what the scenario created.
func (e *Env) forgetList(ctx context.Context, qid string) error {
	if code, out := e.run(ctx, 30*time.Second, nil, "docker", "exec", e.controlPlane(), "rm", "-f", "--",
		path.Join(FootprintDir, qid)); code != 0 {
		return fmt.Errorf("forgetting the list: %s", textutil.Tail(out, 300))
	}
	return nil
}

// CleanScenario finds and removes what the scenario qid created, and returns when it is gone. It returns what
// it found.
//
// Finding nothing, with no list on the control plane either, is an error and not a clean result: a setup
// that created anything has recorded it, so a missing list means the recording failed or the setup never
// got that far, and nothing says the cluster holds only what is left.
//
// The next setup does not start before this returns (see the invariants in lifecycle.go), so it may use the
// same namespace: removing is not enough, the namespaces are waited for until they are gone (NamespaceWait),
// which is also what makes sure that they are not recreated under a cleanup. What does not go away is forced
// where that is safe (see force) and waited for again (ForceWait). Then the cluster is looked at again: only
// if nothing the scenario created is left is the list forgotten. Anything else is an error, and the caller
// replaces the cluster. Safe to call again after a failure.
func (e *Env) CleanScenario(ctx context.Context, qid string) (Leftovers, error) {
	found, listed, err := e.leftovers(ctx, qid)
	if err != nil {
		return found, err
	}
	if !listed && found.Empty() {
		return found, fmt.Errorf("nothing records what %s created, so the cluster can't be said to be clean", qid)
	}
	if err := e.removeLeftovers(ctx, qid, found, false); err != nil {
		return found, err
	}
	left, err := e.awaitClean(ctx, qid, e.cfg.NamespaceWait)
	if err != nil {
		return found, err
	}
	if !left.Empty() {
		e.Life.Step(fmt.Sprintf("Still there after %s: %s. Removing it by force", e.cfg.NamespaceWait, left))
		if err := e.force(ctx, left); err != nil {
			// Not fatal yet: what could not be forced may still go, and the look below says whether it did.
			e.Life.Step(fmt.Sprintf("Could not force it: %v", err))
		}
		if left, err = e.awaitClean(ctx, qid, e.cfg.ForceWait); err != nil {
			return found, err
		}
		if !left.Empty() {
			return found, fmt.Errorf("%s is still there after %s and after forcing it", left, e.cfg.NamespaceWait+e.cfg.ForceWait)
		}
	}
	return found, e.forgetList(ctx, qid)
}
