package env

import (
	"context"
	"fmt"
	"os"
	"slices"
	"strings"
	"sync"
	"time"

	"github.com/theomerkaratas/kubedrill/backend/internal/paths"
	"github.com/theomerkaratas/kubedrill/backend/internal/textutil"
)

const (
	// ParallelSetups is how many setups of one batch run at a time.
	ParallelSetups = 4

	resetNodes  = "source /lab/lib.sh; reset_nodes"
	runSetup    = `source /lab/lib.sh; set -eo pipefail; source "$1"`
	resetStep   = "Resetting what earlier scenarios changed on the nodes"
	outputLimit = 10000
)

type prepared struct {
	code int
	out  string
}

// PrepareResult is what running one setup came to.
type PrepareResult struct {
	OK     bool
	Output string
	// NeedsFullLab: the scenario needs the worker node, and this lab has only the control plane.
	// Nothing was run.
	NeedsFullLab bool
}

// NeedsFullLabText is what the page shows for a scenario this lab can't run.
const NeedsFullLabText = "This scenario needs the full lab, with a worker node. " +
	"This lab runs a single node (LAB_NODES=1): start it without LAB_NODES=1 to run this one."

// Prepare resets the nodes and runs the setup of qid. found is false if there is no such setup,
// busy if the environment can't take it now.
func (e *Env) Prepare(ctx context.Context, qid string) (res PrepareResult, found, busy bool, err error) {
	script := paths.QuestionFile(e.cfg.Questions, qid, "setup.sh")
	if script == "" {
		return PrepareResult{}, false, false, nil
	}
	if q, ok := paths.Find(paths.ReadIndex(e.cfg.Questions), qid); ok && q.NeedsWorker() && e.nodes() == 1 {
		return PrepareResult{Output: NeedsFullLabText, NeedsFullLab: true}, true, false, nil
	}
	work := func() (any, error) {
		started := time.Now()
		e.Life.Step(resetStep)
		code, out := e.run(e.base, e.cfg.SetupTimeout, nil, "bash", "-c", resetNodes)
		if code == NotStarted {
			return nil, fmt.Errorf("could not start the node reset: %s", out)
		}
		if code != 124 {
			e.Life.Step("Running the setup script")
			resetOut := out
			remaining := max(time.Second, e.cfg.SetupTimeout-time.Since(started))
			code, out = e.run(e.base, remaining, e.showProgress(), "bash", "-c", runSetup, "setup", script)
			out = resetOut + out
		}
		took := fmt.Sprintf("%.0fs", time.Since(started).Seconds())
		switch code {
		case 124:
			e.Life.Step(fmt.Sprintf("Setup timed out after %s, checking the control plane", took))
		case 0:
			e.Life.Step(fmt.Sprintf("Setup finished in %s", took))
		default:
			e.Life.Step(fmt.Sprintf("Setup failed after %s (exit code %d)", took, code))
		}
		if code == 124 {
			_, pods := e.run(e.base, 40*time.Second, nil, "docker", "exec", e.controlPlane(), "kubectl",
				"--kubeconfig=/etc/kubernetes/admin.conf", "--request-timeout=20s", "-n", "kube-system", "get", "pods", "-o", "json")
			out = out + "\n\n" + ExplainTimeout(pods)
		}
		return prepared{code, out}, nil
	}
	index := paths.ReadIndex(e.cfg.Questions)
	val, ok, err := e.Life.Prepare(ctx, qid, Describe(qid, index), work)
	if err != nil || !ok {
		return PrepareResult{}, true, !ok && err == nil, err
	}
	p := val.(prepared)
	if p.code != 0 {
		fmt.Fprintf(os.Stderr, "setup of %s failed (exit %d):\n%s\n", qid, p.code, textutil.Tail(p.out, 2000))
	}
	return PrepareResult{OK: p.code == 0, Output: textutil.Tail(p.out, outputLimit)}, true, false, nil
}

func (e *Env) showProgress() func(string) {
	last := ""
	return func(line string) {
		if text := SetupProgress(line); text != "" && text != last {
			last = text
			e.Life.Step(text)
		}
	}
}

// PrepareParallel sets up, a few at a time, those of the given questions whose setups don't get in each
// other's way. It returns the ids that are done; the page prepares the rest one by one.
func (e *Env) PrepareParallel(ctx context.Context, ids []string) (done []string, busy bool, err error) {
	type setup struct{ id, script string }
	var scripts []setup
	seen := map[string]bool{}
	for _, id := range ids {
		if seen[id] {
			continue
		}
		seen[id] = true
		path := paths.QuestionFile(e.cfg.Questions, id, "setup.sh")
		if path == "" {
			continue
		}
		body, err := os.ReadFile(path)
		if err != nil {
			return nil, false, err
		}
		if ParallelSafe(string(body)) {
			scripts = append(scripts, setup{id, path})
		}
	}
	if len(scripts) < 2 {
		return []string{}, false, nil
	}
	index := paths.ReadIndex(e.cfg.Questions)
	if e.nodes() == 1 {
		// Those which need the worker are left to the one-by-one path, which says why they can't run.
		scripts = slices.DeleteFunc(scripts, func(s setup) bool {
			q, ok := paths.Find(index, s.id)
			return ok && q.NeedsWorker()
		})
		if len(scripts) < 2 {
			return []string{}, false, nil
		}
	}

	work := func() (any, error) {
		e.Life.Step(resetStep)
		if code, out := e.run(e.base, e.cfg.SetupTimeout, nil, "bash", "-c", resetNodes); code == NotStarted {
			return nil, fmt.Errorf("could not start the node reset: %s", out)
		}
		slots := make(chan struct{}, ParallelSetups)
		finished := make([]bool, len(scripts))
		var wg sync.WaitGroup
		for i, s := range scripts {
			wg.Add(1)
			go func() {
				defer wg.Done()
				info := Describe(s.id, index)
				name := s.id
				if exam, ok := info["exam"].(map[string]any); ok {
					name = fmt.Sprintf("Question %v", exam["number"])
				} else if title, _ := info["title"].(string); title != "" {
					name = title
				}
				slots <- struct{}{}
				started := time.Now()
				code, out := e.run(e.base, e.cfg.SetupTimeout, nil, "bash", "-c", runSetup, "setup", s.script)
				took := fmt.Sprintf("%.0fs", time.Since(started).Seconds())
				<-slots
				if code != 0 {
					e.Life.Step(fmt.Sprintf("%s did not finish after %s, it will be tried again on its own", name, took))
					fmt.Fprintf(os.Stderr, "setup of %s failed (exit %d):\n%s\n", s.id, code, textutil.Tail(out, 2000))
					return
				}
				e.Life.Step(fmt.Sprintf("%s is ready (%s)", name, took))
				finished[i] = true
			}()
		}
		wg.Wait()
		ok := []string{}
		for i, s := range scripts {
			if finished[i] {
				ok = append(ok, s.id)
			}
		}
		return ok, nil
	}

	names := make([]string, len(scripts))
	for i, s := range scripts {
		names[i] = s.id
	}
	sortStrings(names)
	key := "parallel:" + strings.Join(names, ",")
	val, ok, err := e.Life.Prepare(ctx, key, Job{"title": fmt.Sprintf("%d questions at once", len(scripts))}, work)
	if err != nil || !ok {
		return nil, !ok && err == nil, err
	}
	return val.([]string), false, nil
}
