package env

import (
	"fmt"
	"os"
	"sync"
	"time"

	"github.com/theomerkaratas/kubedrill/backend/internal/paths"
)

// Whether a scenario may be left without deleting the cluster is a question about its setup: if all
// it does is recognised as creating things of its own (see ParallelSafe), and those are in places that
// can be cleaned by name (see footprintVerdict), what it left behind can be found again. Anything that
// can't be told is "not safe", and the cluster is replaced as before.

// Parallel is the answer for one scenario.
type Parallel struct {
	Safe   bool
	Reason string // why not, when not Safe
}

// classified is a cached answer, good for as long as the setup script is the file it was made from.
type classified struct {
	size int64
	mod  time.Time
	Parallel
}

// classifier remembers the answers. The questions volume can change under a running service (the dev
// stack mounts it live), so an answer is only reused while the script has the same size and mtime.
type classifier struct {
	mu    sync.Mutex
	known map[string]classified
}

// SetupParallelSafe says whether the setup of the scenario qid is parallel safe, and if not why. A
// scenario that has no setup script, can't be found or can't be read is not safe.
func (e *Env) SetupParallelSafe(qid string) (bool, string) {
	p := e.classify(qid)
	return p.Safe, p.Reason
}

func (e *Env) classify(qid string) Parallel {
	script := paths.QuestionFile(e.cfg.Questions, qid, "setup.sh")
	if script == "" {
		for _, q := range paths.ReadIndex(e.cfg.Questions) {
			if q.ID == qid {
				return Parallel{Reason: "the scenario has no setup script"}
			}
		}
		return Parallel{Reason: "the scenario is not in the index"}
	}
	info, err := os.Stat(script)
	if err != nil {
		return Parallel{Reason: fmt.Sprintf("the setup script can't be read: %v", err)}
	}
	e.classes.mu.Lock()
	defer e.classes.mu.Unlock()
	key := script
	if c, ok := e.classes.known[key]; ok && c.size == info.Size() && c.mod.Equal(info.ModTime()) {
		return c.Parallel
	}
	body, err := os.ReadFile(script)
	if err != nil {
		return Parallel{Reason: fmt.Sprintf("the setup script can't be read: %v", err)}
	}
	result := Parallel{}
	reason := parallelVerdict(string(body), safeCommandOrLearn)
	if reason == "" {
		reason = footprintVerdict(string(body))
	}
	result.Safe, result.Reason = reason == "", reason
	if e.classes.known == nil {
		e.classes.known = map[string]classified{}
	}
	e.classes.known[key] = classified{size: info.Size(), mod: info.ModTime(), Parallel: result}
	return result
}
