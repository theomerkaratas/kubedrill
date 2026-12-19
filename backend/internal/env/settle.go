package env

import (
	"context"
	"encoding/json"
	"fmt"
	"strings"
	"time"

	"github.com/theomerkaratas/kubedrill/backend/internal/textutil"
)

// Waiting for what a cleanup removed to be gone, and forcing what stays.
//
// Deleting a namespace only asks for it: the namespace is Terminating until everything in it is gone, which
// takes as long as its pods take to stop, and for ever if something in it has a finalizer nothing will
// remove. A scenario may use the same namespace, so CleanScenario does not return before that has been
// settled one way or the other.

// String says what is left, for a message.
func (l Leftovers) String() string {
	var parts []string
	if len(l.Namespaces) > 0 {
		parts = append(parts, "namespaces "+strings.Join(l.Namespaces, ", "))
	}
	if len(l.Cluster) > 0 {
		names := make([]string, len(l.Cluster))
		for i, o := range l.Cluster {
			names[i] = o.String()
		}
		parts = append(parts, strings.Join(names, ", "))
	}
	if len(l.Paths) > 0 {
		parts = append(parts, "paths "+strings.Join(l.Paths, ", "))
	}
	return strings.Join(parts, "; ")
}

// forceLimit is the most objects of one namespace whose finalizers are removed. More than that is not a
// namespace that is stuck on a finalizer or two, so it is left to be replaced.
const forceLimit = 50

// remaining is what the scenario created and the cluster still has: Leftovers, with the paths that are
// really there (the list on the control plane names them whether or not they were removed).
func (e *Env) remaining(ctx context.Context, qid string) (Leftovers, error) {
	found, _, err := e.leftovers(ctx, qid)
	if err != nil {
		return found, err
	}
	found.Paths, err = e.pathsPresent(ctx, found.Paths)
	return found, err
}

// pathsPresent returns those of paths that exist on the control plane.
func (e *Env) pathsPresent(ctx context.Context, paths []string) ([]string, error) {
	if len(paths) == 0 {
		return nil, nil
	}
	code, out := e.run(ctx, 30*time.Second, nil, "docker", append([]string{"exec", e.controlPlane(), "sh", "-c",
		`for p in "$@"; do if [ -e "$p" ] || [ -L "$p" ]; then echo "$p"; fi; done`, "kd"}, paths...)...)
	if code != 0 {
		return nil, fmt.Errorf("could not look for the files: %s", textutil.Tail(out, 300))
	}
	asked := map[string]bool{}
	for _, p := range paths {
		asked[p] = true
	}
	var present []string
	for _, line := range strings.Split(out, "\n") {
		if p := strings.TrimSpace(line); asked[p] {
			present = append(present, p)
		}
	}
	return present, nil
}

// awaitClean looks at the cluster every SettleGap until nothing the scenario created is left, and returns what
// is when wait is over. The error is for a look that could not be made: a cluster that can't be looked at can't
// be said to be clean.
func (e *Env) awaitClean(ctx context.Context, qid string, wait time.Duration) (Leftovers, error) {
	deadline := time.Now().Add(wait)
	for {
		left, err := e.remaining(ctx, qid)
		if err == nil && left.Empty() {
			return left, nil
		}
		if !time.Now().Before(deadline) || ctx.Err() != nil {
			if err == nil && ctx.Err() != nil {
				err = ctx.Err()
			}
			return left, err
		}
		select {
		case <-time.After(e.cfg.SettleGap):
		case <-ctx.Done():
		}
	}
}

// force removes what did not go away, where that can be done without leaving anything behind that would
// come back with a namespace of the same name. Everything it is given belongs to a scenario (the caller found it
// by its label or its list); nothing else is looked at. Errors are collected, and the caller looks at the
// cluster again to see whether it worked.
func (e *Env) force(ctx context.Context, left Leftovers) error {
	var errs []string
	for _, ns := range left.Namespaces {
		if !validNamespace(ns) {
			continue
		}
		if err := e.forceNamespace(ctx, ns); err != nil {
			errs = append(errs, fmt.Sprintf("%s: %v", ns, err))
		}
	}
	for _, o := range left.Cluster {
		if !isClusterKind(o.Kind) || !objectName.MatchString(o.Name) {
			continue
		}
		kind := strings.ToLower(o.Kind)
		// A volume or role that is Terminating waits for a finalizer: let go of it and ask again.
		if code, out := e.kubectl(ctx, 60*time.Second, "patch", kind, o.Name, "--type=merge", "-p", finalizersNull); code != 0 && !notFound(out) {
			errs = append(errs, fmt.Sprintf("%s: %s", o, textutil.Tail(out, 200)))
			continue
		}
		e.kubectl(ctx, 60*time.Second, "delete", kind, o.Name, "--wait=false", "--ignore-not-found")
	}
	if len(errs) > 0 {
		return fmt.Errorf("%s", strings.Join(errs, "; "))
	}
	return nil
}

const finalizersNull = `{"metadata":{"finalizers":null}}`

func notFound(out string) bool {
	return strings.Contains(out, "NotFound") || strings.Contains(out, "not found")
}

// forceNamespace gets a namespace that is being deleted out of Terminating, in the two ways that lose nothing:
//
//  1. What is left in it holds on to it through finalizers: they are removed, and the namespace controller does
//     the rest, as it would have if whatever owned them had been there.
//  2. Nothing is left in it, but the namespace itself still has its finalizer (the controller that would have
//     removed it is not doing it): the finalize call is made, which is what that controller does last.
//
// If something is left in it that has no finalizer, or what is left can't be listed, the controller is not
// working or an API is down. Finalizing then would leave objects in the store that come back with the next
// namespace of that name, so it is refused: the cluster is replaced instead.
func (e *Env) forceNamespace(ctx context.Context, ns string) error {
	doc, found, err := e.namespaceDoc(ctx, ns)
	if err != nil {
		return err
	}
	if !found {
		return nil
	}
	// Only what is being deleted: a namespace that is not may be one a setup has made since.
	if meta, _ := doc["metadata"].(map[string]any); meta["deletionTimestamp"] == nil {
		return fmt.Errorf("it is not being deleted, so it is left alone")
	}
	blockers, total, err := e.namespaceContents(ctx, ns)
	if err != nil {
		return fmt.Errorf("can't tell what is left in it: %w", err)
	}
	if len(blockers) > forceLimit {
		return fmt.Errorf("%d objects in it hold on to it, which is too many to let go of", len(blockers))
	}
	for _, ref := range blockers {
		if code, out := e.kubectl(ctx, 60*time.Second, "patch", ref, "-n", ns, "--type=merge", "-p", finalizersNull); code != 0 && !notFound(out) {
			return fmt.Errorf("could not let go of %s: %s", ref, textutil.Tail(out, 200))
		}
	}
	if len(blockers) > 0 {
		e.Life.Step(fmt.Sprintf("Let go of %d objects that hold on to the namespace %s", len(blockers), ns))
		// Give the namespace controller its turn.
		if e.namespaceGone(ctx, ns, e.cfg.ForceWait/2) {
			return nil
		}
		if _, total, err = e.namespaceContents(ctx, ns); err != nil {
			return fmt.Errorf("can't tell what is left in it: %w", err)
		}
	}
	if total > 0 {
		return fmt.Errorf("%d objects are still in it, so it is not finalized: they would come back with the next namespace of its name", total)
	}
	// Nothing is left. Take the namespace's own finalizers away, as the controller does when it is done.
	doc, found, err = e.namespaceDoc(ctx, ns)
	if err != nil || !found {
		return err
	}
	spec, _ := doc["spec"].(map[string]any)
	if spec == nil {
		spec = map[string]any{}
		doc["spec"] = spec
	}
	spec["finalizers"] = []any{}
	body, err := json.Marshal(doc)
	if err != nil {
		return err
	}
	code, out := e.run(ctx, 60*time.Second, nil, "docker", "exec", e.controlPlane(), "sh", "-c",
		`printf '%s' "$2" | kubectl --kubeconfig=/etc/kubernetes/admin.conf replace --raw "/api/v1/namespaces/$1/finalize" -f -`,
		"kd", ns, string(body))
	if code != 0 {
		return fmt.Errorf("could not finalize it: %s", textutil.Tail(out, 200))
	}
	e.Life.Step("Finalized the namespace " + ns + ", which had nothing left in it")
	return nil
}

// namespaceGone waits (at most wait) for the namespace to be gone.
func (e *Env) namespaceGone(ctx context.Context, ns string, wait time.Duration) bool {
	deadline := time.Now().Add(wait)
	for {
		if _, found, err := e.namespaceDoc(ctx, ns); err == nil && !found {
			return true
		}
		if !time.Now().Before(deadline) || ctx.Err() != nil {
			return false
		}
		select {
		case <-time.After(e.cfg.SettleGap):
		case <-ctx.Done():
		}
	}
}

// namespaceDoc is the namespace as the API has it. found is false if there is none.
func (e *Env) namespaceDoc(ctx context.Context, ns string) (doc map[string]any, found bool, err error) {
	code, out := e.kubectl(ctx, 30*time.Second, "get", "namespace", ns, "--show-managed-fields=false", "-o", "json", "--ignore-not-found")
	if code != 0 {
		return nil, false, fmt.Errorf("could not read the namespace: %s", textutil.Tail(out, 200))
	}
	if strings.TrimSpace(out) == "" {
		return nil, false, nil
	}
	if err := json.Unmarshal([]byte(out), &doc); err != nil {
		return nil, false, fmt.Errorf("could not read the namespace: %v", err)
	}
	return doc, true, nil
}

// namespaceContents lists what is in the namespace, of every kind the API serves. blockers are the ones that have
// finalizers, as references kubectl takes ("deployment.apps/web"). An API that does not answer makes the list
// incomplete, and is an error: it can't be said that nothing is left.
func (e *Env) namespaceContents(ctx context.Context, ns string) (blockers []string, total int, err error) {
	code, out := e.kubectl(ctx, 60*time.Second, "api-resources", "--verbs=list", "--namespaced", "-o", "name")
	kinds := strings.Fields(out)
	if code != 0 || len(kinds) == 0 {
		return nil, 0, fmt.Errorf("could not list the kinds of objects: %s", textutil.Tail(out, 200))
	}
	code, out = e.kubectl(ctx, 120*time.Second, "get", strings.Join(kinds, ","), "-n", ns, "--show-managed-fields=false",
		"-o", "json", "--ignore-not-found")
	if code != 0 {
		return nil, 0, fmt.Errorf("could not list what is in it: %s", textutil.Tail(out, 200))
	}
	var list struct {
		Items []struct {
			APIVersion string `json:"apiVersion"`
			Kind       string `json:"kind"`
			Metadata   struct {
				Name       string   `json:"name"`
				Finalizers []string `json:"finalizers"`
			} `json:"metadata"`
		} `json:"items"`
	}
	if err := json.Unmarshal([]byte(out), &list); err != nil {
		return nil, 0, fmt.Errorf("could not read what is in it: %v", err)
	}
	for _, item := range list.Items {
		if len(item.Metadata.Finalizers) == 0 {
			continue
		}
		ref := strings.ToLower(item.Kind)
		if group, _, ok := strings.Cut(item.APIVersion, "/"); ok {
			ref += "." + group
		}
		blockers = append(blockers, ref+"/"+item.Metadata.Name)
	}
	return blockers, len(list.Items), nil
}
