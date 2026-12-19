// Package env owns the lab cluster: when it runs, stops and starts again, how a question's
// setup runs against it, and the terminal into it.
package env

import (
	"context"
	"encoding/json"
	"fmt"
	"regexp"
	"sort"
	"strings"
	"sync"
	"sync/atomic"
	"time"

	"github.com/theomerkaratas/kubedrill/backend/internal/paths"
	"github.com/theomerkaratas/kubedrill/backend/internal/textutil"
)

// When the lab cluster runs, stops and starts again, and what it is busy with.
//
// Browser tabs that have a scenario or an exam open hold a lease and renew it while they
// are open. Once no lease is left, nothing is running and nobody has used the environment
// for a while, the cluster is put away. If the last tab left a scenario on purpose, the
// cluster is replaced by a fresh spare, which waits paused (no CPU) for the next lease.
// Otherwise (an exam that isn't finished, a tab that stopped answering) it is only stopped,
// and the next lease starts it again.
//
// The Recycle hook is a shortcut for the first case: if the scenario that was left only added things
// that can be taken away again, they are removed and the same cluster is kept, so the next scenario
// doesn't wait for a new one. When it says no, the cluster is replaced as above.
//
// Nothing here talks to Docker or HTTP directly: the Env passes that in, so the rules can be
// tested without a cluster.
const (
	// A lease that isn't renewed expires. Browsers throttle timers in background tabs to
	// about once a minute, so this has to be well above that.
	LeaseTTL = 180 * time.Second
	// How long to wait after the last tab left. Covers a reload and going from one scenario
	// to the next through the menu.
	ReleaseGrace = 30 * time.Second
	// Shown when the cluster was deleted and no spare could be made ahead of time.
	Deleted = "Deleted. A fresh environment is created with your next scenario."
	// How many steps the status keeps for the badge's popover.
	logSize = 300
)

// The lines of a setup's output that are shown while it runs. Only what says "still
// waiting for Kubernetes": the rest names what the setup creates or breaks, which would
// give the task away.
var setupProgress = regexp.MustCompile(`^(Waiting for .+|.+ successfully rolled out|.+ condition met)$`)

// SetupProgress is the line if it is one to show, else "".
func SetupProgress(line string) string {
	line = strings.TrimSpace(line)
	if setupProgress.MatchString(line) {
		return line
	}
	return ""
}

// Job is what the status says the environment is busy with.
type Job map[string]any

func stateStep(value, detail string, job Job) string {
	switch value {
	case "ready":
		return "Ready"
	case "preparing":
		if exam, ok := job["exam"].(map[string]any); ok {
			return fmt.Sprintf("Preparing %v, question %v of %v: %v", exam["name"], exam["number"], exam["total"], job["title"])
		}
		if title, _ := job["title"].(string); title != "" {
			return "Preparing " + title
		}
		return "Preparing " + detail
	case "error":
		return "Error: " + detail
	}
	if detail != "" {
		return detail
	}
	return value
}

// Describe says what a question id refers to, for people. nil if the index doesn't know it.
func Describe(qid string, index []paths.Question) Job {
	var question *paths.Question
	for i := range index {
		if index[i].ID == qid {
			question = &index[i]
			break
		}
	}
	if question == nil {
		return nil
	}
	label, name, _ := strings.Cut(question.Title, ": ")
	if name == "" {
		name = label
	}
	info := Job{"track": strings.ToUpper(question.Exam), "category": label, "title": name, "exam": nil}
	if category := categoryOf(qid); strings.HasPrefix(category, "cka-sim-") {
		number, total := 0, 0
		for _, q := range index {
			if categoryOf(q.ID) == category {
				total++
				if q.ID == qid && number == 0 {
					number = total
				}
			}
		}
		info["exam"] = map[string]any{"name": label, "number": number, "total": total}
	}
	return info
}

func categoryOf(qid string) string {
	parts := strings.Split(qid, "-")
	for i := 1; i < len(parts); i++ {
		if parts[i] != "" && strings.Trim(parts[i], "0123456789") == "" {
			return strings.Join(parts[:i], "-")
		}
	}
	return ""
}

// ExplainTimeout gives a likely reason for a setup that timed out, from `kubectl get pods -n kube-system -o json`.
func ExplainTimeout(podsJSON string) string {
	var doc struct {
		Items []struct {
			Metadata struct {
				Labels map[string]string `json:"labels"`
			} `json:"metadata"`
			Status struct {
				ContainerStatuses []struct {
					Ready        bool `json:"ready"`
					RestartCount int  `json:"restartCount"`
				} `json:"containerStatuses"`
			} `json:"status"`
		} `json:"items"`
	}
	if err := json.Unmarshal([]byte(podsJSON), &doc); err != nil || doc.Items == nil {
		return "The Kubernetes API did not answer, so the cluster itself is probably unhealthy or starved for CPU."
	}
	var broken []string
	for _, pod := range doc.Items {
		switch c := pod.Metadata.Labels["component"]; c {
		case "etcd", "kube-apiserver", "kube-controller-manager", "kube-scheduler":
			ready, restarts := true, 0
			for _, s := range pod.Status.ContainerStatuses {
				ready = ready && s.Ready
				restarts += s.RestartCount
			}
			if len(pod.Status.ContainerStatuses) == 0 {
				ready = false
			}
			if !ready {
				broken = append(broken, fmt.Sprintf("%s (%d restarts)", c, restarts))
			}
		}
	}
	if len(broken) == 0 {
		return "The control plane looks healthy, so the setup script itself took too long."
	}
	sortStrings(broken)
	return "The cluster's control plane is not healthy: " + strings.Join(broken, ", ") + " not ready. " +
		"Setups cannot finish like this. The usual cause is Docker running out of CPU or memory: " +
		"stop other clusters or containers and try again, or use Reset cluster."
}

// Step is one entry of the status log.
type Step struct {
	At   int64  `json:"at"`
	Text string `json:"text"`
}

// Status is what GET /api/env/status and the event stream carry.
type Status struct {
	State   string `json:"state"`
	Detail  string `json:"detail"`
	Job     Job    `json:"job"`
	Elapsed int    `json:"elapsed"`
	Log     []Step `json:"log"`
}

// Hooks are what the lifecycle asks of the cluster. Each returns an error if it can't.
type Hooks struct {
	StopCluster   func(context.Context) error
	StartCluster  func(context.Context) error
	DeleteCluster func(context.Context) error
	CreateSpare   func(context.Context) error // leaves a fresh cluster running
	PauseSpare    func(context.Context) error
	// Recycle, if set, is asked before a cluster is deleted because its scenario was left. It cleans
	// the cluster in place and says whether it can be used again as it is. interrupted tells it that
	// somebody is waiting for the cluster, so it must not wait for anything to finish. It is called
	// with the operation lock held.
	Recycle func(ctx context.Context, interrupted func() bool) bool
	// CheckGuard returns the function that releases the guard, or nil while an answer is being checked.
	CheckGuard func() func()
}

// Options are the knobs the tests turn.
type Options struct {
	Now   func() time.Time
	TTL   time.Duration
	Grace time.Duration
	Log   func(string)
}

type setupRun struct {
	id   string
	done chan struct{}
	val  any
	err  error
}

// Lifecycle is the state machine of the cluster. All its fields are guarded by mu, except that
// operations that take long run holding op (a channel used as a lock that can be tried).
type Lifecycle struct {
	Hooks
	now   func() time.Time
	ttl   time.Duration
	grace time.Duration
	log   func(string)
	base  context.Context // what the work that outlives a request runs under

	op chan struct{} // holding it means a start, stop, setup or reset is in progress

	mu        sync.Mutex
	state     string
	detail    string
	job       Job
	steps     []Step
	since     time.Time
	leases    map[string]time.Time
	stopAfter time.Time
	discard   bool // the last tab left a scenario on purpose, so its environment is to be deleted
	setup     *setupRun
	changed   chan struct{} // replaced on every change; wakes the log streams

	tasks sync.WaitGroup

	joined atomic.Int32 // callers that came back to a setup that was already running; for tests
}

func NewLifecycle(base context.Context, hooks Hooks, opts Options) *Lifecycle {
	l := &Lifecycle{Hooks: hooks, now: opts.Now, ttl: opts.TTL, grace: opts.Grace, log: opts.Log, base: base,
		op: make(chan struct{}, 1), state: "starting", detail: "Starting Docker",
		leases: map[string]time.Time{}, changed: make(chan struct{})}
	if l.now == nil {
		l.now = time.Now
	}
	if l.ttl == 0 {
		l.ttl = LeaseTTL
	}
	if l.grace == 0 {
		l.grace = ReleaseGrace
	}
	if l.log == nil {
		l.log = func(string) {}
	}
	l.since = l.now()
	// Until the first tab shows up, give the page a full TTL to load.
	l.stopAfter = l.now().Add(l.ttl)
	return l
}

// Lock takes the operation lock, waiting for it. Release it with Unlock.
func (l *Lifecycle) Lock()   { l.op <- struct{}{} }
func (l *Lifecycle) Unlock() { <-l.op }

// TryLock takes the operation lock if nobody holds it.
func (l *Lifecycle) TryLock() bool {
	select {
	case l.op <- struct{}{}:
		return true
	default:
		return false
	}
}

// Locked says whether an operation is in progress.
func (l *Lifecycle) Locked() bool { return len(l.op) == 1 }

// Wait returns when every task started with Spawn has finished. For tests.
func (l *Lifecycle) Wait() { l.tasks.Wait() }

// Spawn runs f in the background.
func (l *Lifecycle) Spawn(f func()) {
	l.tasks.Add(1)
	go func() {
		defer l.tasks.Done()
		f()
	}()
}

func (l *Lifecycle) State() string {
	l.mu.Lock()
	defer l.mu.Unlock()
	return l.state
}

func (l *Lifecycle) Detail() string {
	l.mu.Lock()
	defer l.mu.Unlock()
	return l.detail
}

func (l *Lifecycle) SetState(value, detail string) { l.SetStateJob(value, detail, nil) }

func (l *Lifecycle) SetStateJob(value, detail string, job Job) {
	l.mu.Lock()
	l.setStateLocked(value, detail, job)
	l.mu.Unlock()
}

func (l *Lifecycle) setStateLocked(value, detail string, job Job) {
	changed := value != l.state || detail != l.detail
	if changed {
		l.since = l.now()
	}
	l.state, l.detail, l.job = value, detail, job
	l.log(fmt.Sprintf("[%s] %s", value, detail))
	if changed || len(l.steps) == 0 {
		l.recordLocked(stateStep(value, detail, job))
	} else {
		l.notifyLocked()
	}
}

func (l *Lifecycle) recordLocked(text string) {
	l.steps = append(l.steps, Step{At: time.Now().UnixMilli(), Text: textutil.Head(text, 500)})
	if len(l.steps) > logSize {
		l.steps = append([]Step(nil), l.steps[len(l.steps)-logSize:]...)
	}
	l.notifyLocked()
}

func (l *Lifecycle) notifyLocked() {
	close(l.changed)
	l.changed = make(chan struct{})
}

// Step records something worth showing about the work in progress.
func (l *Lifecycle) Step(text string) {
	l.mu.Lock()
	defer l.mu.Unlock()
	l.log(fmt.Sprintf("[%s] %s", l.state, text))
	l.recordLocked(text)
}

func (l *Lifecycle) Status() Status {
	l.mu.Lock()
	defer l.mu.Unlock()
	return l.statusLocked()
}

func (l *Lifecycle) statusLocked() Status {
	return Status{State: l.state, Detail: l.detail, Job: l.job, Elapsed: int(l.now().Sub(l.since).Seconds()),
		Log: append([]Step{}, l.steps...)}
}

// Updates calls send with the status now and after every change, and with nil when nothing
// happened for a while. It returns when ctx ends or send fails.
func (l *Lifecycle) Updates(ctx context.Context, heartbeat time.Duration, send func(*Status) error) error {
	for {
		l.mu.Lock()
		event := l.changed // taken with the status, so a change during the send isn't missed
		status := l.statusLocked()
		l.mu.Unlock()
		if err := send(&status); err != nil {
			return err
		}
		for woke := false; !woke; {
			timer := time.NewTimer(heartbeat)
			select {
			case <-event:
				woke = true
			case <-timer.C:
				if err := send(nil); err != nil {
					return err
				}
			case <-ctx.Done():
				timer.Stop()
				return ctx.Err()
			}
			timer.Stop()
		}
	}
}

// Touch counts as use: the cluster isn't put away for a while.
func (l *Lifecycle) Touch() { l.TouchFor(-1) }

func (l *Lifecycle) TouchFor(d time.Duration) {
	l.mu.Lock()
	defer l.mu.Unlock()
	l.touchLocked(d)
}

func (l *Lifecycle) touchLocked(d time.Duration) {
	if d < 0 {
		d = l.grace
	}
	if until := l.now().Add(d); until.After(l.stopAfter) {
		l.stopAfter = until
	}
}

// Acquire holds or renews the lease of one browser tab.
func (l *Lifecycle) Acquire(lease string) {
	l.mu.Lock()
	l.leases[lease] = l.now().Add(l.ttl)
	l.discard = false
	// While an operation runs, whoever ends it wakes the cluster if somebody is waiting for it.
	wake := !l.Locked() && l.reserveWakeLocked()
	l.mu.Unlock()
	if wake {
		l.Spawn(l.Wake)
	}
}

// reserveWakeLocked turns a stopped cluster that somebody is waiting for into a starting one,
// and says whether the caller is the one to start it. The transition is what makes it happen once.
func (l *Lifecycle) reserveWakeLocked() bool {
	if l.state != "stopped" {
		return false
	}
	l.setStateLocked("starting", "Starting the cluster", nil)
	return true
}

// WakeIfWaiting starts a stopped cluster if a tab holds a lease on it. For whoever has just given
// up the operation lock after leaving the cluster stopped: a lease taken meanwhile could not wake it.
func (l *Lifecycle) WakeIfWaiting() {
	l.mu.Lock()
	wake := l.inUseLocked() && l.reserveWakeLocked()
	l.mu.Unlock()
	if wake {
		l.Spawn(l.Wake)
	}
}

// Release gives a lease up. discard: the tab left a scenario on purpose. now: it navigated away
// from it, so there is no point waiting for a reload.
func (l *Lifecycle) Release(lease string, discard, now bool) {
	l.mu.Lock()
	_, held := l.leases[lease]
	delete(l.leases, lease)
	immediately := false
	if held && len(l.leases) == 0 {
		l.discard = discard
		// A closing page may only be reloading, so it gets a grace period to come back.
		immediately = discard && now
		wait := l.grace
		if immediately {
			wait = 0
		}
		l.stopAfter = l.now().Add(wait)
	}
	l.mu.Unlock()
	if immediately {
		l.Spawn(func() { l.Tick(l.base) })
	}
}

func (l *Lifecycle) inUseLocked() bool {
	now := l.now()
	for k, until := range l.leases {
		if !until.After(now) {
			delete(l.leases, k)
		}
	}
	return len(l.leases) > 0
}

// InUse says whether a tab holds a lease.
func (l *Lifecycle) InUse() bool {
	l.mu.Lock()
	defer l.mu.Unlock()
	return l.inUseLocked()
}

// Wake starts the cluster that was stopped.
func (l *Lifecycle) Wake() {
	l.Lock()
	defer l.Unlock()
	l.SetState("starting", "Starting the cluster")
	if err := l.StartCluster(l.base); err != nil {
		l.SetState("error", err.Error())
		return
	}
	l.Touch()
	l.SetState("ready", "")
}

// idleLocked says whether the cluster has been left alone long enough to be put away.
func (l *Lifecycle) idleLocked() bool {
	idle := l.state == "ready"
	if l.discard {
		idle = idle || l.state == "stopped" || l.state == "error"
	}
	return idle && !l.inUseLocked() && !l.now().Before(l.stopAfter)
}

// Tick stops or deletes the cluster if it is idle. Returns true if it did.
func (l *Lifecycle) Tick(ctx context.Context) bool {
	l.mu.Lock()
	idle := l.idleLocked() && !l.Locked()
	l.mu.Unlock()
	if !idle {
		return false
	}
	release := l.CheckGuard()
	if release == nil { // an answer is being checked right now
		l.Touch()
		return false
	}
	defer release()
	// Without waiting: whoever holds the lock is doing something to the cluster, so it isn't idle.
	if !l.TryLock() {
		return false
	}
	// A lease may have come, or a setup have run, since the first look. Decide again, holding the lock.
	l.mu.Lock()
	if !l.idleLocked() {
		l.mu.Unlock()
		l.Unlock()
		return false
	}
	del := l.discard
	l.discard = false
	if del {
		l.setStateLocked("stopping", "Deleting the environment of the scenario you left", nil)
	} else {
		l.setStateLocked("stopping", "No scenario or exam is open", nil)
	}
	l.mu.Unlock()

	acted := func() bool {
		defer l.Unlock()
		var err error
		verb := "stop"
		if del && l.Recycle != nil {
			l.SetState("stopping", "Cleaning up after the scenario you left")
			if l.Recycle(ctx, l.InUse) {
				l.shelve(ctx)
				return true
			}
			l.SetState("stopping", "Deleting the environment of the scenario you left")
		}
		if del {
			verb = "delete"
			err = l.DeleteCluster(ctx)
		} else {
			err = l.StopCluster(ctx)
		}
		if err != nil {
			l.SetState("error", fmt.Sprintf("Could not %s the cluster: %v", verb, err))
			return false
		}
		if del {
			l.warm(ctx)
		} else {
			l.SetState("stopped", "Stopped to save CPU and memory. It starts again with your next scenario.")
		}
		return true
	}()
	if acted {
		l.WakeIfWaiting() // somebody opened a scenario in the meantime
	}
	return acted
}

// warm replaces the cluster that was just deleted. Called with the lock held.
func (l *Lifecycle) warm(ctx context.Context) {
	l.SetState("warming", "Creating a fresh environment for your next scenario")
	if err := l.CreateSpare(ctx); err != nil {
		l.Step(fmt.Sprintf("Could not create it ahead of time: %v", err))
		l.SetState("stopped", Deleted)
		return
	}
	l.shelve(ctx)
}

// shelve takes care of a fresh cluster that is running: whoever waits for it gets it, else it is
// paused. Called with the lock held.
func (l *Lifecycle) shelve(ctx context.Context) {
	if l.InUse() { // somebody is already waiting for it
		l.Touch()
		l.SetState("ready", "")
		return
	}
	if err := l.PauseSpare(ctx); err != nil {
		// It works, it just isn't paused. The normal idle stop will pick it up.
		l.Step(fmt.Sprintf("Could not pause the fresh environment: %v", err))
		l.Touch()
		l.SetState("ready", "")
		return
	}
	l.SetState("stopped", "A fresh environment is waiting for your next scenario.")
}

// Prepare runs work as the setup of qid. ok is false if the environment can't take it now.
//
// The work doesn't belong to the request: a browser that disconnects (ctx ends) doesn't
// interrupt a setup halfway, and one that comes back while it runs waits for that run instead
// of starting another.
func (l *Lifecycle) Prepare(ctx context.Context, qid string, info Job, work func() (any, error)) (val any, ok bool, err error) {
	l.mu.Lock()
	if run := l.setup; run != nil && run.id == qid {
		l.mu.Unlock()
		l.joined.Add(1)
		return l.await(ctx, run)
	}
	if !l.Locked() && l.reserveWakeLocked() {
		l.mu.Unlock()
		l.Spawn(l.Wake)
		return nil, false, nil
	}
	if l.Locked() || l.state != "ready" || !l.TryLock() {
		l.mu.Unlock()
		return nil, false, nil
	}
	job := Job{"id": qid}
	for k, v := range info {
		job[k] = v
	}
	l.setStateLocked("preparing", qid, job)
	run := &setupRun{id: qid, done: make(chan struct{})}
	l.setup = run
	l.mu.Unlock()

	l.Spawn(func() {
		defer func() {
			if r := recover(); r != nil {
				run.err = fmt.Errorf("setup panicked: %v", r)
			}
			l.mu.Lock()
			l.setup = nil
			l.touchLocked(-1)
			l.setStateLocked("ready", "", nil)
			l.mu.Unlock()
			l.Unlock()
			close(run.done)
		}()
		run.val, run.err = work()
	})
	return l.await(ctx, run)
}

func (l *Lifecycle) await(ctx context.Context, run *setupRun) (any, bool, error) {
	select {
	case <-run.done:
		return run.val, true, run.err
	case <-ctx.Done():
		return nil, false, ctx.Err()
	}
}

// Watch ticks every interval until ctx ends.
func (l *Lifecycle) Watch(ctx context.Context, interval time.Duration) {
	t := time.NewTicker(interval)
	defer t.Stop()
	for {
		select {
		case <-ctx.Done():
			return
		case <-t.C:
			l.Tick(ctx)
		}
	}
}

func sortStrings(s []string) { sort.Strings(s) }
