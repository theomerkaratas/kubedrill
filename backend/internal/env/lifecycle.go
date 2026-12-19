// Package env owns the lab cluster: when it runs, stops and starts again, how a question's
// setup runs against it, and the terminal into it.
package env

import (
	"context"
	"encoding/json"
	"errors"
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
// Nothing here talks to Docker or HTTP directly: the Env passes that in, so the rules can be
// tested without a cluster.
//
// Leaving a scenario normally deletes the cluster and makes a spare. If the setups that ran on the cluster
// are all parallel safe, and what they created can be found again, the cluster stays and only what they
// created is removed, in the background, while the state is "ready": see "Cleaning up" below.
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
	// The most a cleanup may take: it holds up the setup that comes after it. Bigger than what the hook itself
	// waits for (see Config.NamespaceWait and ForceWait), so that the hook is the one to say what it was waiting for.
	DefaultCleanLimit = 5 * time.Minute
	// How long a setup waits for the check that is running before it gives up on replacing the cluster.
	DefaultGuardWait = 90 * time.Second
	guardPoll        = 100 * time.Millisecond
	// CleanedStep is logged when a cleanup has removed everything. The audit (backend/tools/audit_parallel_safe.py)
	// reads the log for it.
	CleanedStep = "Removed what the scenario you left created"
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
	// CheckGuard returns the function that releases the guard, or nil while an answer is being checked.
	CheckGuard func() func()
	// ParallelSafe says whether the setup of a scenario is parallel safe, and if not why. A cluster is only
	// kept when every scenario that ran on it is. Without it every scenario is not safe.
	ParallelSafe func(qid string) (bool, string)
	// CleanScenario removes what the setup of a scenario created, leaving the cluster running. It must be
	// safe to call again after a failure, and when nothing is left. Without it the cluster is always replaced.
	CleanScenario func(ctx context.Context, qid string) error
}

// Options are the knobs the tests turn.
type Options struct {
	Now   func() time.Time
	TTL   time.Duration
	Grace time.Duration
	Log   func(string)
	// CleanLimit is how long a cleanup may take in all. The hook is given a context that ends then, and what is
	// not removed by then counts as a failure. Zero: DefaultCleanLimit.
	CleanLimit time.Duration
	// GuardWait is how long a setup that has to replace the cluster waits for an answer that is being checked.
	// Zero: DefaultGuardWait.
	GuardWait time.Duration
}

// usedScenario is a scenario whose setup started on the cluster. safe is the verdict on the script when the
// setup was accepted, not the one on whatever the file is by the time the scenario is left (the questions
// can change under a running service). A verdict of "not safe" is never replaced by a later "safe": the
// setup that ran first may have left what only a new cluster gets rid of.
type usedScenario struct {
	id   string
	safe bool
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

	cleanLimit time.Duration
	guardWait  time.Duration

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

	// Cleaning up. used lists the scenarios whose setup started on this cluster and whose leftovers have not
	// been removed (in the order they started), each with the verdict on the setup that ran. unclean: a cleanup
	// failed or a setup may have left things that were not recorded, so the cluster can't be trusted to hold
	// only what the scenarios created. cleanDone is non-nil while a cleanup runs, and closed when it ends.
	used      []usedScenario
	unclean   bool
	cleanDone chan struct{}
	// dirty: a cleanup failed, so what the scenario that was left created may still be on the cluster. Unlike
	// unclean (which only means the record may be incomplete) nothing may run on such a cluster: it is replaced
	// when it is idle, or by the setup that comes next, whichever is first.
	dirty bool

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
	l.cleanLimit, l.guardWait = opts.CleanLimit, opts.GuardWait
	if l.cleanLimit == 0 {
		l.cleanLimit = DefaultCleanLimit
	}
	if l.guardWait == 0 {
		l.guardWait = DefaultGuardWait
	}
	l.since = l.now()
	// Until the first tab shows up, give the page a full TTL to load.
	l.stopAfter = l.now().Add(l.ttl)
	return l
}

// Cleaning up
//
// Leaving a scenario whose setups were all parallel safe keeps the cluster and removes what they created
// (CleanScenario hook) in the background. The invariants, which everything below relies on:
//
//  1. Only Tick starts a cleanup, and only while it holds the operation lock. It hands the lock back
//     at once, so a cleanup never holds it: the state stays "ready", and the next Prepare is accepted
//     while the cleanup runs. At most one cleanup runs at a time, because Tick does not act while
//     cleanDone is set.
//  2. A setup does not start before the cleanup that was running when it was accepted has finished
//     (waitForCleanup, in Prepare). Two scenarios may use the same namespace or the same /course
//     directory, and a cleanup that removed them after the setup made them again would break it. The
//     wait is for the removal only: it never waits for a namespace to be gone, fresh_ns does that.
//  3. Anything that does something to the whole cluster (stopping, deleting, resetting, starting,
//     cleaning the disk) does not run alongside a cleanup. They take the lock through Lock or TryLock,
//     which wait for the cleanup or refuse; Tick does not count a cluster that is being cleaned as idle.
//     Prepare takes the lock through tryOp, which does not look at the cleanup, because of 2.
//  4. A cleanup takes mu only for short moments and never takes the operation lock, so nothing that
//     waits for it (a setup holding the lock, Lock) can wait on something that waits for them.
//  5. A setup that fails (what it recorded may be incomplete), or a scenario that is not parallel safe,
//     replaces the cluster the next time a scenario is left, as before. used is emptied only by a cleanup,
//     or when the cluster is replaced (ClusterReplaced).
//  5b. A cleanup that fails, or that does not end within CleanLimit, makes the cluster dirty, and nothing may
//     run on a dirty cluster: Tick replaces it as soon as it is idle, and a setup replaces it first (holding the
//     check guard) if it is the one that comes next. Either way it is the old path: DeleteCluster and a new
//     cluster. If that fails too, the setup fails and says so; it never runs on the dirty cluster.
//  6. The check guard (what keeps answers from being checked while the cluster is stopped or deleted)
//     is held until the cleanup ends: Tick hands it to the cleanup. A check that comes meanwhile gets the
//     same "try again" as during a stop.

// Lock takes the operation lock, waiting for it and for a cleanup that is running. Release it with Unlock.
func (l *Lifecycle) Lock() {
	l.op <- struct{}{}
	l.waitForCleanup() // holding the lock: no new cleanup can start
}

func (l *Lifecycle) Unlock() { <-l.op }

// TryLock takes the operation lock if nobody holds it and no cleanup is running.
func (l *Lifecycle) TryLock() bool {
	if !l.tryOp() {
		return false
	}
	if l.cleaning() { // holding the lock: no cleanup can start, so this is not going to change to true
		l.Unlock()
		return false
	}
	return true
}

// tryOp takes the operation lock if nobody holds it, whether or not a cleanup is running.
func (l *Lifecycle) tryOp() bool {
	select {
	case l.op <- struct{}{}:
		return true
	default:
		return false
	}
}

func (l *Lifecycle) cleaning() bool {
	l.mu.Lock()
	defer l.mu.Unlock()
	return l.cleanDone != nil
}

// waitForCleanup returns when no cleanup is running.
func (l *Lifecycle) waitForCleanup() {
	for {
		l.mu.Lock()
		done := l.cleanDone
		l.mu.Unlock()
		if done == nil {
			return
		}
		<-done
	}
}

// ClusterReplaced says that the cluster is a new one: nothing that scenarios created is left on it.
func (l *Lifecycle) ClusterReplaced() {
	l.mu.Lock()
	l.used, l.unclean, l.dirty = nil, false, false
	l.mu.Unlock()
}

// Untracked says that a setup may have left things that were not recorded (it failed or was cut short), so
// the cluster is replaced, not cleaned, the next time a scenario is left.
func (l *Lifecycle) Untracked() {
	l.mu.Lock()
	l.unclean = true
	l.mu.Unlock()
}

// noteUsedLocked records that the setup of id started, with the verdict on its script.
func (l *Lifecycle) noteUsedLocked(id string, safe bool) {
	for i := range l.used {
		if l.used[i].id == id {
			l.used[i].safe = l.used[i].safe && safe
			return
		}
	}
	l.used = append(l.used, usedScenario{id, safe})
}

// fastLeave returns the scenarios to clean up if the cluster can be kept, else nil.
func (l *Lifecycle) fastLeave() []string {
	l.mu.Lock()
	defer l.mu.Unlock()
	if !l.discard || l.state != "ready" || l.unclean || len(l.used) == 0 || l.CleanScenario == nil {
		return nil
	}
	ids := make([]string, 0, len(l.used))
	for _, u := range l.used {
		if !u.safe {
			return nil
		}
		ids = append(ids, u.id)
	}
	return ids
}

// cleanUp removes what the scenarios created. It ends the cleanup that beginCleanupLocked started, and
// releases the check guard that Tick handed to it. The hook is given a context that ends after CleanLimit,
// so a cleanup that waits for something that never happens still ends. A cleanup that fails marks the cluster
// dirty, which is what makes the next step replace it (see markDirtyLocked).
func (l *Lifecycle) cleanUp(ids []string, done chan struct{}, release func()) {
	failed := false
	ctx, cancel := context.WithTimeout(l.base, l.cleanLimit)
	defer func() {
		cancel()
		if r := recover(); r != nil {
			l.Step(fmt.Sprintf("Cleaning up panicked: %v", r))
			failed = true
		}
		l.mu.Lock()
		l.cleanDone = nil
		l.touchLocked(-1) // the idle period counts from the end
		if failed {
			l.markDirtyLocked() // after the line above: a dirty cluster does not get an idle period
		}
		l.notifyLocked()
		l.mu.Unlock()
		close(done)
		release()
	}()
	for _, id := range ids {
		if err := l.CleanScenario(ctx, id); err != nil {
			failed = true
			l.Step(fmt.Sprintf("Could not remove everything %s created: %v", id, err))
		}
	}
	if failed {
		l.Step("The cluster is replaced with a fresh one, so that nothing the scenario left is in your way")
	} else {
		l.Step(CleanedStep)
	}
}

// markDirtyLocked records that a cleanup failed. The cluster may hold what the scenario created, so it is
// replaced, and not left for a scenario to find: by the setup that is waiting for the cleanup or comes next
// (replaceDirty), or, if nobody is, by the next Tick, which is made to find the cluster idle and to be
// deleting it (that is what leaving a scenario does) because the old path does not go through the cleanup.
func (l *Lifecycle) markDirtyLocked() {
	l.dirty, l.unclean = true, true
	if !l.inUseLocked() {
		l.discard = true
		l.stopAfter = l.now()
	}
}

// beginCleanupLocked marks the start of a cleanup of ids, which the caller then runs with cleanUp.
func (l *Lifecycle) beginCleanupLocked() chan struct{} {
	done := make(chan struct{})
	l.cleanDone = done
	l.used = nil
	l.touchLocked(-1)
	l.log("[" + l.state + "] Removing what the scenario you left created")
	l.recordLocked("Removing what the scenario you left created")
	return done
}

// Locked says whether an operation is in progress.
func (l *Lifecycle) Locked() bool { return len(l.op) == 1 }

// SetupParallelSafe asks the hooks whether the setup of the scenario qid is parallel safe, and says why
// not if it isn't. Without an answer it isn't.
func (l *Lifecycle) SetupParallelSafe(qid string) (bool, string) {
	if l.ParallelSafe == nil {
		return false, "nothing classifies scenarios"
	}
	return l.ParallelSafe(qid)
}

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
	// A cluster that is being cleaned is not idle: it is not stopped or deleted underneath the cleanup.
	return idle && l.cleanDone == nil && !l.inUseLocked() && !l.now().Before(l.stopAfter)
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
	// The guard is released when Tick returns, unless a cleanup takes it over.
	guarded := true
	defer func() {
		if guarded {
			release()
		}
	}()
	// Without waiting: whoever holds the lock is doing something to the cluster, so it isn't idle.
	if !l.TryLock() {
		return false
	}
	// Holding the lock no setup starts, so what ran on the cluster doesn't change while this asks about it.
	keep := l.fastLeave()
	// A lease may have come, or a setup have run, since the first look. Decide again, holding the lock.
	l.mu.Lock()
	if !l.idleLocked() {
		l.mu.Unlock()
		l.Unlock()
		return false
	}
	del := l.discard
	l.discard = false
	if del && keep != nil {
		// The cluster stays. The state stays "ready" and the lock is handed back at once (see "Cleaning up").
		done := l.beginCleanupLocked()
		l.mu.Unlock()
		guarded = false
		l.Spawn(func() { l.cleanUp(keep, done, release) })
		l.Unlock()
		return true
	}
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
			l.ClusterReplaced() // nothing a scenario created is left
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
	return l.PrepareFor(ctx, qid, []string{qid}, info, work)
}

// PrepareFor is Prepare for a run that is known as key and sets up the scenarios ids, which are the ones
// to clean up after (a batch of setups is one run with many scenarios).
func (l *Lifecycle) PrepareFor(ctx context.Context, key string, ids []string, info Job, work func() (any, error)) (val any, ok bool, err error) {
	qid := key
	// The verdicts are asked for now, not when the scenario is left: they are about the scripts that run.
	// The hook may read files, so this is before taking mu.
	safe := make([]bool, len(ids))
	for i, id := range ids {
		safe[i], _ = l.SetupParallelSafe(id)
	}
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
	// tryOp, not TryLock: a cleanup that is running does not refuse a setup, the setup waits for it.
	if l.Locked() || l.state != "ready" || !l.tryOp() {
		l.mu.Unlock()
		return nil, false, nil
	}
	// Recorded before it runs: a setup that is killed halfway has still left things.
	for i, id := range ids {
		l.noteUsedLocked(id, safe[i])
	}
	waiting := l.cleanDone != nil
	job := Job{"id": qid}
	for k, v := range info {
		job[k] = v
	}
	l.setStateLocked("preparing", qid, job)
	run := &setupRun{id: qid, done: make(chan struct{})}
	l.setup = run
	l.mu.Unlock()

	l.Spawn(func() {
		keepState := false // the cluster was deleted and could not be made again: the state says so
		defer func() {
			if r := recover(); r != nil {
				run.err = fmt.Errorf("setup panicked: %v", r)
			}
			l.mu.Lock()
			l.setup = nil
			l.touchLocked(-1)
			if !keepState {
				l.setStateLocked("ready", "", nil)
			}
			l.mu.Unlock()
			l.Unlock()
			close(run.done)
		}()
		if waiting {
			l.Step("Waiting for what the scenario you left created to be removed")
		}
		l.waitForCleanup()
		// Nothing runs on a cluster that holds what the scenario you left created (see 5b).
		if err := l.replaceDirty(qid, ids, safe, job, &keepState); err != nil {
			run.err = err
			return
		}
		run.val, run.err = work()
	})
	return l.await(ctx, run)
}

// takeGuard takes the check guard, waiting for an answer that is being checked (at most GuardWait).
func (l *Lifecycle) takeGuard() (func(), error) {
	if l.CheckGuard == nil {
		return func() {}, nil
	}
	deadline := time.Now().Add(l.guardWait)
	for {
		if release := l.CheckGuard(); release != nil {
			return release, nil
		}
		left := time.Until(deadline)
		if left <= 0 {
			return nil, errors.New("an answer is being checked, so the environment can't be replaced now. Try again in a moment")
		}
		time.Sleep(min(guardPoll, left))
	}
}

// replaceDirty replaces a cluster that a failed cleanup left dirty, before the setup of ids runs on it.
// Called holding the operation lock, after the cleanup has ended. It does what leaving a scenario does on the
// old path (DeleteCluster, then a new cluster), holding the check guard, so no check meets the cluster
// half way. If it can't, the setup does not run: the dirty mark stays, so the next setup tries again, and keepState is
// set when the cluster is gone, because then the state is not "ready".
func (l *Lifecycle) replaceDirty(key string, ids []string, safe []bool, job Job, keepState *bool) error {
	l.mu.Lock()
	dirty := l.dirty
	l.mu.Unlock()
	if !dirty {
		return nil
	}
	l.Step("What the scenario you left created could not be removed, so a fresh environment is created first")
	release, err := l.takeGuard()
	if err != nil {
		return err
	}
	defer release()
	if l.DeleteCluster == nil || l.CreateSpare == nil {
		return errors.New("the environment can't be replaced")
	}
	if err := l.DeleteCluster(l.base); err != nil {
		l.SetState("error", fmt.Sprintf("Could not delete the cluster: %v", err))
		*keepState = true
		return fmt.Errorf("could not delete the cluster: %w", err)
	}
	l.ClusterReplaced() // nothing a scenario created is left
	l.SetState("warming", "Creating a fresh environment for your scenario")
	if err := l.CreateSpare(l.base); err != nil {
		l.Step(fmt.Sprintf("Could not create it: %v", err))
		l.SetState("stopped", Deleted)
		*keepState = true
		return fmt.Errorf("could not create a fresh environment: %w", err)
	}
	// The setup that is about to run is what is on the new cluster.
	l.mu.Lock()
	for i, id := range ids {
		l.noteUsedLocked(id, safe[i])
	}
	l.setStateLocked("preparing", key, job)
	l.mu.Unlock()
	return nil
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
