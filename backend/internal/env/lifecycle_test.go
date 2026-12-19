package env

import (
	"context"
	"errors"
	"fmt"
	"reflect"
	"slices"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"

	"github.com/theomerkaratas/kubedrill/backend/internal/paths"
)

type fixture struct {
	t                            *testing.T
	life                         *Lifecycle
	mu                           sync.Mutex
	calls                        []string
	now                          atomic.Int64 // seconds
	checking                     atomic.Bool
	startErr, spareErr, pauseErr error
	stopHook                     func()
	startHold                    chan struct{} // while set, a start waits for it to be closed
	cleanHold                    chan struct{} // while set, a cleanup waits for it to be closed
	cleanErr                     error
	deleteErr                    error
}

// holdStart makes the next start wait, so that a test can look at the cluster while it is starting.
func (f *fixture) holdStart() chan struct{} {
	f.startHold = make(chan struct{})
	return f.startHold
}

func (f *fixture) call(name string) {
	f.mu.Lock()
	f.calls = append(f.calls, name)
	f.mu.Unlock()
}

func (f *fixture) got() []string {
	f.mu.Lock()
	defer f.mu.Unlock()
	return append([]string(nil), f.calls...)
}

func (f *fixture) advance(seconds int64) { f.now.Add(seconds) }

func newFixture(t *testing.T) *fixture {
	f := &fixture{t: t}
	f.now.Store(1000)
	hooks := Hooks{
		StopCluster: func(context.Context) error {
			f.call("stop")
			if f.stopHook != nil {
				f.stopHook()
			}
			return nil
		},
		StartCluster: func(context.Context) error {
			if h := f.startHold; h != nil {
				<-h
			}
			f.call("start")
			return f.startErr
		},
		DeleteCluster: func(context.Context) error { f.call("delete"); return f.deleteErr },
		CreateSpare: func(context.Context) error {
			f.call("create spare")
			return f.spareErr
		},
		PauseSpare: func(context.Context) error {
			f.call("pause")
			return f.pauseErr
		},
		CheckGuard: func() func() {
			if f.checking.Load() {
				return nil
			}
			return func() {}
		},
	}
	f.life = NewLifecycle(context.Background(), hooks, Options{
		Now: func() time.Time { return time.Unix(f.now.Load(), 0) }, TTL: 180 * time.Second, Grace: 30 * time.Second})
	f.life.SetState("ready", "")
	return f
}

func (f *fixture) tick() bool { return f.life.Tick(context.Background()) }

func (f *fixture) expect(want ...string) {
	f.t.Helper()
	got := f.got()
	if len(got) == 0 && len(want) == 0 {
		return
	}
	if !reflect.DeepEqual(got, want) {
		f.t.Fatalf("calls %q, want %q", got, want)
	}
}

func (f *fixture) state(want string) {
	f.t.Helper()
	if got := f.life.State(); got != want {
		f.t.Fatalf("state %q (%s), want %q", got, f.life.Detail(), want)
	}
}

func (f *fixture) is(got bool, want bool, what string) {
	f.t.Helper()
	if got != want {
		f.t.Fatalf("%s: got %v, want %v", what, got, want)
	}
}

func (f *fixture) openAndLeave() {
	f.life.Acquire("tab")
	f.life.Release("tab", false, false)
	f.advance(31)
}

func TestLeavingStopsAfterTheGracePeriod(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("tab")
	f.life.Release("tab", false, false)
	f.advance(29)
	f.is(f.tick(), false, "before the grace period")
	f.advance(2)
	f.is(f.tick(), true, "after the grace period")
	f.expect("stop")
	f.state("stopped")
}

func TestNothingIsStoppedWhileAScenarioIsOpen(t *testing.T) {
	f := newFixture(t)
	for range 20 {
		f.life.Acquire("tab")
		f.advance(120)
		f.is(f.tick(), false, "tick")
	}
	f.expect()
}

func TestReloadReacquiresWithinTheGracePeriod(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("old")
	f.life.Release("old", false, false)
	f.advance(5)
	f.life.Acquire("new")
	f.advance(100)
	f.is(f.tick(), false, "tick")
}

func TestAnotherTabKeepsTheClusterRunning(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("a")
	f.life.Acquire("b")
	f.life.Release("a", false, false)
	f.advance(100)
	f.is(f.tick(), false, "tick")
}

func TestATabThatVanishesExpires(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("tab")
	f.advance(179)
	f.is(f.tick(), false, "before the ttl")
	f.advance(2)
	f.is(f.tick(), true, "after the ttl")
	f.expect("stop")
}

func TestNotStoppedWhileAnAnswerIsChecked(t *testing.T) {
	f := newFixture(t)
	f.openAndLeave()
	f.checking.Store(true)
	f.is(f.tick(), false, "tick")
	f.expect()
}

func TestTerminalInputCountsAsUse(t *testing.T) {
	f := newFixture(t)
	f.openAndLeave()
	f.life.Touch()
	f.is(f.tick(), false, "tick")
}

func TestAnErrorStateIsLeftAlone(t *testing.T) {
	f := newFixture(t)
	f.openAndLeave()
	f.life.SetState("error", "boom")
	f.is(f.tick(), false, "tick")
	f.state("error")
}

func (f *fixture) leaveScenario() {
	f.life.Acquire("tab")
	f.life.Release("tab", true, false)
	f.advance(31)
}

func TestLeavingAScenarioDeletesTheClusterAndKeepsASpare(t *testing.T) {
	f := newFixture(t)
	f.leaveScenario()
	f.is(f.tick(), true, "tick")
	f.expect("delete", "create spare", "pause")
	f.state("stopped")
	if !strings.Contains(f.life.Detail(), "waiting for your next scenario") {
		t.Fatal(f.life.Detail())
	}
	f.is(f.tick(), false, "second tick")
}

func TestDiscardWaitsForTheGracePeriod(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("tab")
	f.life.Release("tab", true, false)
	f.advance(29)
	f.is(f.tick(), false, "tick")
}

func TestNavigatingAwayDeletesAtOnce(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("tab")
	f.life.Release("tab", true, true)
	f.life.Wait()
	f.expect("delete", "create spare", "pause")
}

func TestNavigatingAwayInOneTabKeepsTheClusterOfAnother(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("a")
	f.life.Acquire("b")
	f.life.Release("a", true, true)
	f.life.Wait()
	f.expect()
}

func TestPausingAnExamStillGetsTheGracePeriod(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("tab")
	f.life.Release("tab", false, true)
	f.life.Wait()
	f.is(f.tick(), false, "tick")
	f.expect()
}

func TestAReloadKeepsTheCluster(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("old")
	f.life.Release("old", true, false)
	f.life.Acquire("new")
	f.advance(100)
	f.is(f.tick(), false, "tick")
	f.expect()
}

func TestTheLastTabDecides(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("scenario")
	f.life.Acquire("exam")
	f.life.Release("scenario", true, false)
	f.life.Release("exam", false, false)
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.expect("stop")
}

func TestATabThatVanishesOnlyStopsIt(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("tab")
	f.advance(181)
	f.is(f.tick(), true, "tick")
	f.expect("stop")
}

func TestAStoppedClusterIsDeletedWhenItsScenarioWasLeft(t *testing.T) {
	f := newFixture(t)
	f.life.SetState("stopped", "")
	f.life.Acquire("tab") // wakes it: let that finish
	f.life.Wait()
	f.life.SetState("stopped", "")
	f.calls = nil
	f.life.Release("tab", true, false)
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.expect("delete", "create spare", "pause")
}

func TestTheNextScenarioWakesTheSpare(t *testing.T) {
	f := newFixture(t)
	f.leaveScenario()
	f.tick()
	f.calls = nil
	f.life.Acquire("tab")
	f.life.Wait()
	f.expect("start")
	f.state("ready")
}

func TestComingBackWhileTheSpareIsCreatedDoesNotPauseIt(t *testing.T) {
	f := newFixture(t)
	f.leaveScenario()
	finish := make(chan struct{})
	started := make(chan struct{})
	f.life.CreateSpare = func(context.Context) error {
		f.call("create spare")
		close(started)
		<-finish
		return nil
	}
	done := make(chan bool)
	go func() { done <- f.tick() }()
	<-started
	f.state("warming")
	f.life.Acquire("tab")
	close(finish)
	<-done
	f.expect("delete", "create spare")
	f.state("ready")
}

func TestNoSetupStartsWhileTheSpareIsCreated(t *testing.T) {
	f := newFixture(t)
	f.life.SetState("warming", "")
	_, ok, err := f.life.Prepare(context.Background(), "a-1-x", nil, func() (any, error) {
		t.Error("must not run")
		return nil, nil
	})
	if ok || err != nil {
		t.Fatalf("ok=%v err=%v", ok, err)
	}
}

func TestASpareThatCannotBeCreatedIsCreatedLater(t *testing.T) {
	f := newFixture(t)
	f.leaveScenario()
	f.spareErr = errors.New("no disk space")
	f.tick()
	f.expect("delete", "create spare")
	f.state("stopped")
	if !strings.Contains(f.life.Detail(), "created with your next scenario") {
		t.Fatal(f.life.Detail())
	}
}

func TestASpareThatCannotBePausedIsStoppedLikeAnyIdleCluster(t *testing.T) {
	f := newFixture(t)
	f.leaveScenario()
	f.pauseErr = errors.New("freezer unavailable")
	f.tick()
	f.state("ready")
	f.advance(31)
	f.is(f.tick(), true, "tick")
	if calls := f.got(); calls[len(calls)-1] != "stop" {
		t.Fatal(calls)
	}
}

func TestAnUnfinishedExamGetsNoSpare(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("exam")
	f.life.Release("exam", false, false)
	f.advance(31)
	f.tick()
	f.expect("stop")
}

func TestLeavingDuringSetupLetsItFinishThenStops(t *testing.T) {
	f := newFixture(t)
	finish := make(chan struct{})
	started := make(chan struct{})
	f.life.Acquire("tab")
	result := make(chan any)
	go func() {
		v, _, _ := f.life.Prepare(context.Background(), "helm-1-x", nil, func() (any, error) {
			close(started)
			<-finish
			f.call("setup done")
			return "ok", nil
		})
		result <- v
	}()
	<-started
	f.state("preparing")
	f.life.Release("tab", false, false)
	f.advance(500)
	f.is(f.tick(), false, "tick during the setup")
	close(finish)
	if v := <-result; v != "ok" {
		t.Fatal(v)
	}
	f.life.Wait()
	f.state("ready")
	f.is(f.tick(), false, "grace counts from the end of the setup")
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.expect("setup done", "stop")
}

func TestADisconnectedClientDoesNotInterruptTheSetup(t *testing.T) {
	f := newFixture(t)
	finish := make(chan struct{})
	started := make(chan struct{})
	ctx, cancel := context.WithCancel(context.Background())
	returned := make(chan error)
	go func() {
		_, _, err := f.life.Prepare(ctx, "helm-1-x", nil, func() (any, error) {
			close(started)
			<-finish
			f.call("setup done")
			return nil, nil
		})
		returned <- err
	}()
	<-started
	cancel()
	if err := <-returned; !errors.Is(err, context.Canceled) {
		t.Fatalf("the request should end with its context: %v", err)
	}
	f.state("preparing")
	f.is(f.life.Locked(), true, "locked")
	close(finish)
	f.life.Wait()
	f.expect("setup done")
	f.state("ready")
}

func TestComingBackDuringASetupWaitsForIt(t *testing.T) {
	f := newFixture(t)
	finish := make(chan struct{})
	started := make(chan struct{})
	var runs atomic.Int32
	work := func() (any, error) {
		if runs.Add(1) == 1 {
			close(started)
		}
		<-finish
		return "done", nil
	}
	firstCtx, cancelFirst := context.WithCancel(context.Background())
	go f.life.Prepare(firstCtx, "a-1-x", nil, work)
	<-started
	again := make(chan any)
	go func() {
		v, _, _ := f.life.Prepare(context.Background(), "a-1-x", nil, work)
		again <- v
	}()
	for f.life.joined.Load() == 0 { // the second caller is waiting on the first's run
		time.Sleep(time.Millisecond)
	}
	cancelFirst()
	close(finish)
	if v := <-again; v != "done" || runs.Load() != 1 {
		t.Fatalf("v=%v runs=%d", v, runs.Load())
	}
}

func TestASecondSetupIsRefused(t *testing.T) {
	f := newFixture(t)
	finish := make(chan struct{})
	started := make(chan struct{})
	go f.life.Prepare(context.Background(), "a-1-x", nil, func() (any, error) {
		close(started)
		<-finish
		return nil, nil
	})
	<-started
	if _, ok, _ := f.life.Prepare(context.Background(), "b-1-x", nil, func() (any, error) { return nil, nil }); ok {
		t.Fatal("a second setup was accepted")
	}
	close(finish)
	f.life.Wait()
}

func (f *fixture) stopped() {
	f.openAndLeave()
	f.is(f.tick(), true, "tick")
	f.calls = nil
}

func TestOpeningAScenarioStartsTheCluster(t *testing.T) {
	f := newFixture(t)
	f.stopped()
	hold := f.holdStart()
	f.life.Acquire("tab")
	f.state("starting")
	close(hold)
	f.life.Wait()
	f.expect("start")
	f.state("ready")
}

func TestPrepareOnAStoppedClusterStartsItAndAsksForARetry(t *testing.T) {
	f := newFixture(t)
	f.stopped()
	hold := f.holdStart()
	_, ok, _ := f.life.Prepare(context.Background(), "a-1-x", nil, func() (any, error) {
		t.Error("must not run yet")
		return nil, nil
	})
	f.is(ok, false, "ok")
	f.state("starting")
	close(hold)
	f.life.Wait()
	f.state("ready")
}

func TestAFailedStartIsReported(t *testing.T) {
	f := newFixture(t)
	f.stopped()
	f.startErr = errors.New("api server did not become ready")
	f.life.Acquire("tab")
	f.life.Wait()
	f.state("error")
	if !strings.Contains(f.life.Status().Detail, "did not become ready") {
		t.Fatal(f.life.Status().Detail)
	}
}

func TestScenarioOpenedWhileItWasStopping(t *testing.T) {
	f := newFixture(t)
	f.stopHook = func() { f.life.Acquire("tab") }
	f.openAndLeave()
	f.is(f.tick(), true, "tick")
	f.life.Wait()
	f.expect("stop", "start")
	f.state("ready")
}

var index = []paths.Question{
	{Exam: "cka", ID: "helm-02-rollback", Title: "Helm: Roll back a release"},
	{Exam: "cka", ID: "cka-sim-j-01-first", Title: "Exam Simulator #10: First task"},
	{Exam: "cka", ID: "cka-sim-j-02-second", Title: "Exam Simulator #10: Second task"},
	{Exam: "cka", ID: "cka-sim-k-01-other", Title: "Exam Simulator #11: Other"},
}

func TestDescribe(t *testing.T) {
	if got := Describe("helm-02-rollback", index); !reflect.DeepEqual(got,
		Job{"track": "CKA", "category": "Helm", "title": "Roll back a release", "exam": nil}) {
		t.Errorf("a scenario: %v", got)
	}
	if got := Describe("cka-sim-j-02-second", index)["exam"]; !reflect.DeepEqual(got,
		map[string]any{"name": "Exam Simulator #10", "number": 2, "total": 2}) {
		t.Errorf("an exam question: %v", got)
	}
	if Describe("nope-1-x", index) != nil {
		t.Error("an unknown id")
	}
}

func (f *fixture) texts() []string {
	var out []string
	for _, s := range f.life.Status().Log {
		out = append(out, s.Text)
	}
	return out
}

func TestTheStatusNamesTheJobAndDropsItWhenFinished(t *testing.T) {
	f := newFixture(t)
	var seen Status
	f.life.Prepare(context.Background(), "helm-02-rollback", Describe("helm-02-rollback", index), func() (any, error) {
		seen = f.life.Status()
		return nil, nil
	})
	if seen.State != "preparing" || seen.Job["title"] != "Roll back a release" || seen.Job["id"] != "helm-02-rollback" {
		t.Fatalf("%+v", seen)
	}
	f.life.Wait()
	if f.life.Status().Job != nil {
		t.Fatal("the job was kept")
	}
}

func TestTheJobIsDroppedWhenTheSetupFails(t *testing.T) {
	f := newFixture(t)
	_, ok, err := f.life.Prepare(context.Background(), "helm-02-rollback", nil, func() (any, error) { return nil, errors.New("boom") })
	if !ok || err == nil {
		t.Fatalf("ok=%v err=%v", ok, err)
	}
	f.life.Wait()
	if f.life.Status().Job != nil {
		t.Fatal("the job was kept")
	}
	f.state("ready")
}

func TestASetupThatPanicsIsReportedAndFreesTheEnvironment(t *testing.T) {
	f := newFixture(t)
	_, ok, err := f.life.Prepare(context.Background(), "helm-02-rollback", nil, func() (any, error) { panic("oops") })
	if !ok || err == nil || !strings.Contains(err.Error(), "oops") {
		t.Fatalf("ok=%v err=%v", ok, err)
	}
	f.life.Wait()
	f.state("ready")
	f.is(f.life.Locked(), false, "locked")
}

func TestSetupIsLoggedFromStartToReady(t *testing.T) {
	f := newFixture(t)
	f.life.Prepare(context.Background(), "helm-02-rollback", Describe("helm-02-rollback", index), func() (any, error) {
		f.life.Step("Running the setup script")
		return nil, nil
	})
	f.life.Wait()
	want := []string{"Ready", "Preparing Roll back a release", "Running the setup script", "Ready"}
	if got := f.texts(); !reflect.DeepEqual(got, want) {
		t.Fatalf("%q", got)
	}
}

func TestAnExamQuestionIsNamed(t *testing.T) {
	f := newFixture(t)
	f.life.Prepare(context.Background(), "cka-sim-j-02-second", Describe("cka-sim-j-02-second", index), func() (any, error) { return nil, nil })
	f.life.Wait()
	for _, text := range f.texts() {
		if text == "Preparing Exam Simulator #10, question 2 of 2: Second task" {
			return
		}
	}
	t.Fatalf("%q", f.texts())
}

func TestRepeatingAStateIsNotLoggedTwiceAndTheLogIsBounded(t *testing.T) {
	f := newFixture(t)
	f.life.SetState("ready", "")
	if got := f.texts(); !reflect.DeepEqual(got, []string{"Ready"}) {
		t.Fatalf("%q", got)
	}
	for n := range 500 {
		f.life.Step(fmt.Sprintf("step %d", n))
	}
	texts := f.texts()
	if len(texts) != 300 || texts[299] != "step 499" {
		t.Fatalf("%d entries, last %q", len(texts), texts[len(texts)-1])
	}
}

func TestUpdates(t *testing.T) {
	f := newFixture(t)
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	got := make(chan *Status, 10)
	go f.life.Updates(ctx, time.Hour, func(s *Status) error { got <- s; return nil })
	recv := func() *Status {
		select {
		case s := <-got:
			return s
		case <-time.After(2 * time.Second):
			t.Fatal("no update")
			return nil
		}
	}
	if s := recv(); s.State != "ready" {
		t.Fatalf("the current status comes first: %+v", s)
	}
	select {
	case <-got:
		t.Fatal("an update without a change")
	case <-time.After(30 * time.Millisecond):
	}
	f.life.Step("Starting node cka-worker")
	if s := recv(); s.Log[len(s.Log)-1].Text != "Starting node cka-worker" {
		t.Fatalf("%+v", s.Log)
	}
}

func TestUpdatesHeartbeatAndEveryPanel(t *testing.T) {
	f := newFixture(t)
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	beats := make(chan *Status, 10)
	go f.life.Updates(ctx, 10*time.Millisecond, func(s *Status) error { beats <- s; return nil })
	<-beats // the status
	select {
	case s := <-beats:
		if s != nil {
			t.Fatalf("expected a heartbeat, got %+v", s)
		}
	case <-time.After(2 * time.Second):
		t.Fatal("no heartbeat")
	}

	a, b := make(chan *Status, 100), make(chan *Status, 100)
	go f.life.Updates(ctx, time.Hour, func(s *Status) error { a <- s; return nil })
	go f.life.Updates(ctx, time.Hour, func(s *Status) error { b <- s; return nil })
	<-a
	<-b
	f.life.Step("both")
	for _, c := range []chan *Status{a, b} {
		select {
		case s := <-c:
			if s.Log[len(s.Log)-1].Text != "both" {
				t.Fatalf("%+v", s.Log)
			}
		case <-time.After(2 * time.Second):
			t.Fatal("a panel missed the step")
		}
	}
}

func TestUpdatesEndWhenSendFails(t *testing.T) {
	f := newFixture(t)
	want := errors.New("closed")
	if err := f.life.Updates(context.Background(), time.Hour, func(*Status) error { return want }); err != want {
		t.Fatal(err)
	}
}

func TestSetupProgress(t *testing.T) {
	for _, line := range []string{
		`Waiting for deployment "checkout" rollout to finish: 1 of 2 updated replicas are available...`,
		`deployment "checkout" successfully rolled out`, "pod/web condition met"} {
		if SetupProgress(line) != line {
			t.Errorf("%q should be shown", line)
		}
	}
	for _, line := range []string{"service/checkout patched", "deployment.apps/checkout created",
		`namespace "shop" deleted`, "selector changed to app=chekout", ""} {
		if SetupProgress(line) != "" {
			t.Errorf("%q gives the task away", line)
		}
	}
}

func pods(components map[string]bool) string {
	var items []string
	for name, ok := range components {
		restarts := 51
		if ok {
			restarts = 0
		}
		items = append(items, fmt.Sprintf(`{"metadata":{"labels":{"component":%q}},"status":{"containerStatuses":[{"ready":%v,"restartCount":%d}]}}`,
			strings.ReplaceAll(name, "_", "-"), ok, restarts))
	}
	return `{"items":[` + strings.Join(items, ",") + `]}`
}

func TestExplainTimeout(t *testing.T) {
	text := ExplainTimeout(pods(map[string]bool{"kube_controller_manager": false, "etcd": true}))
	if !strings.Contains(text, "kube-controller-manager (51 restarts) not ready") || strings.Contains(text, "etcd") {
		t.Error(text)
	}
	if !strings.Contains(ExplainTimeout(pods(map[string]bool{"etcd": true, "kube_scheduler": true})), "looks healthy") {
		t.Error("healthy control plane")
	}
	if !strings.Contains(ExplainTimeout("timed out after 40s"), "did not answer") {
		t.Error("api not answering")
	}
}

// A lease that comes after the idle check must keep the cluster, deleted or stopped.
func TestALeaseTakenBeforeTheStopKeepsTheCluster(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("tab")
	f.life.Release("tab", true, false) // discard
	f.advance(31)
	f.stopHook = func() { t.Error("stopped") }
	// the idle check passes, then a tab comes back before Tick holds the lock: the guard hook runs between
	f.life.CheckGuard = func() func() {
		f.life.Acquire("tab2")
		return func() {}
	}
	f.is(f.tick(), false, "a lease came meanwhile")
	f.expect()
	f.state("ready")
}

// A tab that arrives while the cluster is stopped starts it once, however Tick and Acquire interleave.
func TestAStoppedClusterIsWokenOnce(t *testing.T) {
	f := newFixture(t)
	f.stopped()
	hold := f.holdStart()
	f.life.Acquire("a")
	f.life.Acquire("b")
	f.life.WakeIfWaiting()
	f.state("starting")
	close(hold)
	f.life.Wait()
	f.expect("start")
}

// The fast path: leaving a scenario whose setups are all parallel safe keeps the cluster and removes only
// what they created.

// canKeep makes the scenarios in safe parallel safe (every other one is not) and records what is cleaned.
func (f *fixture) canKeep(safe ...string) {
	f.life.ParallelSafe = func(qid string) (bool, string) {
		if slices.Contains(safe, qid) {
			return true, ""
		}
		return false, "not in the list"
	}
	f.life.CleanScenario = func(_ context.Context, qid string) error {
		f.call("clean " + qid)
		if f.cleanHold != nil {
			<-f.cleanHold
		}
		return f.cleanErr
	}
}

// setup runs the setup of qid on the cluster, like a page that opened the scenario.
func (f *fixture) setup(qid string) {
	f.t.Helper()
	_, ok, err := f.life.Prepare(context.Background(), qid, nil, func() (any, error) {
		f.call("setup " + qid)
		return nil, nil
	})
	if !ok || err != nil {
		f.t.Fatalf("setup %s: ok=%v err=%v", qid, ok, err)
	}
}

// settle waits for every background task, and ends the test if they do not finish: a task that is stuck
// shows up as a failure and not a hang.
func (f *fixture) settle() {
	f.t.Helper()
	done := make(chan struct{})
	go func() { f.life.Wait(); close(done) }()
	select {
	case <-done:
	case <-time.After(5 * time.Second):
		f.t.Fatalf("tasks did not finish (calls %q, state %s)", f.got(), f.life.State())
	}
}

// guards counts the check guards that were taken and not yet released.
func (f *fixture) guards() *atomic.Int32 {
	var held atomic.Int32
	f.life.CheckGuard = func() func() {
		held.Add(1)
		return func() { held.Add(-1) }
	}
	return &held
}

// waitFor ends the test if cond does not become true: a deadlock shows up as a failure and not a hang.
func (f *fixture) waitFor(what string, cond func() bool) {
	f.t.Helper()
	for deadline := time.Now().Add(5 * time.Second); !cond(); {
		if time.Now().After(deadline) {
			f.t.Fatalf("timed out waiting for %s (calls %q, state %s)", what, f.got(), f.life.State())
		}
		time.Sleep(time.Millisecond)
	}
}

func TestLeavingASafeScenarioKeepsTheCluster(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.state("ready") // the next scenario can start at once
	f.settle()
	f.expect("setup a-1-x", "clean a-1-x")
	f.state("ready")
	f.is(f.life.cleaning(), false, "cleaning")
	// Nothing is left to clean, and the idle stop is as before, counted from the end of the cleanup.
	f.is(f.tick(), false, "tick during the grace period")
	f.advance(31)
	f.is(f.tick(), true, "tick after it")
	f.expect("setup a-1-x", "clean a-1-x", "stop")
}

func TestLeavingAnUnsafeScenarioStillReplacesTheCluster(t *testing.T) {
	f := newFixture(t)
	f.canKeep("other-1-x")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.expect("setup a-1-x", "delete", "create spare", "pause")
	f.state("stopped")
}

func TestOneUnsafeScenarioOnTheClusterReplacesIt(t *testing.T) {
	f := newFixture(t)
	f.canKeep("safe-1-x")
	f.life.Acquire("tab")
	f.setup("unsafe-1-x")
	f.life.Release("tab", false, false) // closed the tab: the cluster is only stopped, with what it left
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.settle()
	f.calls = nil
	f.life.Acquire("tab")
	f.settle() // wakes the stopped cluster
	f.setup("safe-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.expect("start", "setup safe-1-x", "delete", "create spare", "pause")
}

func TestWithoutHooksTheClusterIsAlwaysReplaced(t *testing.T) {
	f := newFixture(t)
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.tick()
	f.expect("setup a-1-x", "delete", "create spare", "pause")
}

func TestNoSetupMeansNothingToCleanAndTheOldPath(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.leaveScenario() // a scenario without a setup: what the terminal did is not recorded
	f.is(f.tick(), true, "tick")
	f.expect("delete", "create spare", "pause")
}

func TestAClusterThatIsNotRunningIsReplaced(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.life.SetState("stopped", "")
	f.is(f.tick(), true, "tick")
	f.expect("setup a-1-x", "delete", "create spare", "pause")
}

func TestEveryScenarioThatRanIsCleaned(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x", "b-1-x", "c-1-x")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.setup("b-1-x")
	f.setup("a-1-x") // once
	// A batch of setups is one run of many scenarios.
	_, ok, _ := f.life.PrepareFor(context.Background(), "parallel:c-1-x,b-1-x", []string{"b-1-x", "c-1-x"}, nil,
		func() (any, error) { f.call("batch"); return nil, nil })
	f.is(ok, true, "batch")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.settle()
	f.expect("setup a-1-x", "setup b-1-x", "setup a-1-x", "batch", "clean a-1-x", "clean b-1-x", "clean c-1-x")
}

func TestACleanedClusterIsNotCleanedAgain(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.tick()
	f.settle()
	f.life.Acquire("tab")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.expect("setup a-1-x", "clean a-1-x", "delete", "create spare", "pause") // nothing ran since: old path
}

// The cluster is not left to hold what a failed cleanup did not remove: when nobody is waiting for it, it is
// replaced as soon as it is idle, which is what leaving a scenario does.
func TestAFailedCleanupReplacesTheClusterAtOnceWhenIdle(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x", "b-1-x")
	f.cleanErr = errors.New("kubectl timed out")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.tick()
	f.settle()
	f.state("ready")
	if !slices.ContainsFunc(f.texts(), func(s string) bool { return strings.Contains(s, "kubectl timed out") }) {
		t.Fatal(f.texts())
	}
	// No lease and no grace period to wait for: the next tick replaces it, with no scenario left in between.
	f.is(f.tick(), true, "tick")
	f.expect("setup a-1-x", "clean a-1-x", "delete", "create spare", "pause")
	f.state("stopped")
	// The new cluster is trusted again.
	f.cleanErr = nil
	f.life.Acquire("tab")
	f.settle() // wakes the spare
	f.setup("b-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.tick()
	f.settle()
	if got := f.got(); got[len(got)-1] != "clean b-1-x" {
		t.Fatal(got)
	}
}

// The next scenario's setup does not run on a cluster that holds what the scenario you left created: it
// replaces it first.
func TestASetupAfterAFailedCleanupReplacesTheClusterFirst(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x", "b-1-x")
	f.cleanErr = errors.New("namespace demo is still there")
	held := f.guards()
	f.cleanHold = make(chan struct{})
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, true)
	f.waitFor("the cleanup", func() bool { return len(f.got()) == 2 })
	f.waitFor("the lock to be handed back", func() bool { return !f.life.Locked() })
	f.life.Acquire("tab2")
	done := make(chan struct{})
	go func() {
		f.setup("b-1-x")
		close(done)
	}()
	f.waitFor("the setup to wait", func() bool {
		return slices.Contains(f.texts(), "Waiting for what the scenario you left created to be removed")
	})
	close(f.cleanHold) // the cleanup fails
	<-done
	f.expect("setup a-1-x", "clean a-1-x", "delete", "create spare", "setup b-1-x") // no pause: somebody is waiting
	f.state("ready")
	f.is(held.Load() == 0, true, "no guard is left held")
	if !slices.Contains(f.texts(), "What the scenario you left created could not be removed, so a fresh environment is created first") {
		t.Fatal(f.texts())
	}
	// What ran on the new cluster is recorded, and cleaned when it is left.
	f.cleanErr = nil
	f.life.Release("tab2", true, false)
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.settle()
	if got := f.got(); got[len(got)-1] != "clean b-1-x" {
		t.Fatalf("%q", got)
	}
	// And the cluster is not replaced again.
	f.expect("setup a-1-x", "clean a-1-x", "delete", "create spare", "setup b-1-x", "clean b-1-x")
}

// The replacement is the one thing that touches the whole cluster from inside a setup, so it does not start
// under a check, and gives up (without deleting anything) if the check does not end.
func TestReplacingADirtyClusterWaitsForTheCheckThatIsRunning(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x", "b-1-x")
	f.cleanErr = errors.New("namespace demo is still there")
	f.life.guardWait = 5 * time.Second
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.tick()
	f.settle()
	f.life.Acquire("tab")

	f.checking.Store(true)
	done := make(chan struct{})
	go func() {
		f.setup("b-1-x")
		close(done)
	}()
	f.waitFor("the setup to be accepted", func() bool { return f.life.State() == "preparing" })
	time.Sleep(50 * time.Millisecond)
	f.expect("setup a-1-x", "clean a-1-x") // nothing was done to the cluster under the check
	f.checking.Store(false)                // the check ends
	<-done
	f.expect("setup a-1-x", "clean a-1-x", "delete", "create spare", "setup b-1-x")
}

func TestReplacingADirtyClusterGivesUpIfTheCheckNeverEnds(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x", "b-1-x")
	f.cleanErr = errors.New("namespace demo is still there")
	f.life.guardWait = 50 * time.Millisecond
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.tick()
	f.settle()
	f.life.Acquire("tab")
	f.checking.Store(true)
	_, ok, err := f.life.Prepare(context.Background(), "b-1-x", nil, func() (any, error) {
		f.call("setup b-1-x")
		return nil, nil
	})
	if !ok || err == nil || !strings.Contains(err.Error(), "being checked") {
		t.Fatalf("ok=%v err=%v", ok, err)
	}
	f.state("ready")
	f.expect("setup a-1-x", "clean a-1-x") // it did not run on the dirty cluster, and nothing was deleted
	// Once the check is over the next try replaces it.
	f.checking.Store(false)
	f.setup("b-1-x")
	f.expect("setup a-1-x", "clean a-1-x", "delete", "create spare", "setup b-1-x")
}

func TestAReplacementThatFailsDoesNotRunTheSetup(t *testing.T) {
	// The old cluster can't be deleted: it is still the dirty one, and says so.
	f := newFixture(t)
	f.canKeep("a-1-x", "b-1-x")
	f.cleanErr = errors.New("namespace demo is still there")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.tick()
	f.settle()
	f.life.Acquire("tab")
	f.deleteErr = errors.New("kind delete failed")
	_, ok, err := f.life.Prepare(context.Background(), "b-1-x", nil, func() (any, error) { f.call("setup b-1-x"); return nil, nil })
	if !ok || err == nil || !strings.Contains(err.Error(), "kind delete failed") {
		t.Fatalf("ok=%v err=%v", ok, err)
	}
	f.state("error")
	f.expect("setup a-1-x", "clean a-1-x", "delete")

	// The old one is gone but no new one could be made: like a spare that could not be made, the next scenario creates it.
	f = newFixture(t)
	f.canKeep("a-1-x", "b-1-x")
	f.cleanErr = errors.New("namespace demo is still there")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.tick()
	f.settle()
	f.life.Acquire("tab")
	f.spareErr = errors.New("no space left")
	_, ok, err = f.life.Prepare(context.Background(), "b-1-x", nil, func() (any, error) { f.call("setup b-1-x"); return nil, nil })
	if !ok || err == nil || !strings.Contains(err.Error(), "no space left") {
		t.Fatalf("ok=%v err=%v", ok, err)
	}
	f.state("stopped")
	f.is(f.life.Detail() == Deleted, true, "detail")
	f.expect("setup a-1-x", "clean a-1-x", "delete", "create spare")
	// The cluster is not dirty any more: it is not there. The next lease starts it as after any deletion.
	f.spareErr = nil
	f.settle()
	f.life.Acquire("tab")
	f.settle()
	f.state("ready")
}

// A cleanup waits for things that may never happen, so it is bounded, and what it did not finish counts as a failure.
func TestACleanupThatTakesTooLongEndsAndIsAFailure(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.life.cleanLimit = 30 * time.Millisecond
	f.life.CleanScenario = func(ctx context.Context, qid string) error {
		f.call("clean " + qid)
		<-ctx.Done() // waits for a namespace that never goes
		return ctx.Err()
	}
	held := f.guards()
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.tick()
	f.settle()
	f.is(f.life.cleaning(), false, "cleaning")
	f.is(held.Load() == 0, true, "the check guard is released")
	if !slices.ContainsFunc(f.texts(), func(s string) bool { return strings.Contains(s, "deadline exceeded") }) {
		t.Fatal(f.texts())
	}
	f.is(f.tick(), true, "the cluster is replaced")
	f.expect("setup a-1-x", "clean a-1-x", "delete", "create spare", "pause")
}

// A setup that failed is tried again on the same cluster: only a failed cleanup makes the cluster be replaced
// before a setup.
func TestARetriedSetupDoesNotReplaceTheCluster(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Untracked() // the setup of another scenario of the batch failed
	f.setup("a-1-x")
	f.expect("setup a-1-x", "setup a-1-x")
}

// An answer that is being checked keeps the cleanup from starting: it is not removing things under a check.
func TestNothingIsCleanedWhileAnAnswerIsChecked(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.checking.Store(true)
	f.is(f.tick(), false, "tick under a check")
	f.settle()
	f.expect("setup a-1-x")
	f.checking.Store(false)
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.settle()
	f.expect("setup a-1-x", "clean a-1-x")
}

func TestACleanupThatPanicsDoesNotWedgeTheCluster(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.life.CleanScenario = func(context.Context, string) error { panic("boom") }
	held := f.guards()
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.tick()
	f.settle()
	f.is(f.life.cleaning(), false, "cleaning")
	f.is(held.Load() == 0, true, "the check guard is released")
	f.waitFor("the lock", f.life.TryLock) // a cleanup that never ended would keep it refused
	f.life.Unlock()
}

// The next scenario is accepted at once, but its setup starts after the removal: both may use the same
// namespace or the same /course directory.
func TestTheNextScenarioIsAcceptedAtOnceAndSetsUpAfterTheCleanup(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x", "b-1-x")
	f.cleanHold = make(chan struct{})
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, true) // spawns the Tick, which hands the lock back; the cleanup waits for cleanHold
	f.waitFor("the cleanup", func() bool { return len(f.got()) == 2 })
	// Tick hands the lock back just after starting the cleanup, which is not held for it.
	f.waitFor("the lock to be handed back", func() bool { return !f.life.Locked() })
	f.is(f.life.cleaning(), true, "still cleaning")
	f.state("ready")

	f.life.Acquire("tab2")
	done := make(chan struct{})
	go func() {
		f.setup("b-1-x")
		close(done)
	}()
	f.waitFor("the setup to be accepted", func() bool { return f.life.State() == "preparing" })
	// The worker says it is waiting before it starts waiting.
	f.waitFor("the setup to wait", func() bool {
		return slices.Contains(f.texts(), "Waiting for what the scenario you left created to be removed")
	})
	f.expect("setup a-1-x", "clean a-1-x") // accepted, not started
	close(f.cleanHold)
	<-done
	f.expect("setup a-1-x", "clean a-1-x", "setup b-1-x")
	f.state("ready")
}

func TestNothingActsOnTheWholeClusterWhileItIsCleaned(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.cleanHold = make(chan struct{})
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.tick()
	f.waitFor("the cleanup", func() bool { return len(f.got()) == 2 })

	f.waitFor("the lock to be handed back", func() bool { return !f.life.Locked() })
	f.advance(1000)
	f.is(f.tick(), false, "an idle stop during the cleanup")
	f.is(f.life.TryLock(), false, "TryLock")
	f.is(f.life.Locked(), false, "the lock itself is free")
	locked := make(chan struct{})
	go func() {
		f.life.Lock()
		close(locked)
		f.life.Unlock()
	}()
	select {
	case <-locked:
		t.Fatal("Lock did not wait for the cleanup")
	case <-time.After(20 * time.Millisecond):
	}
	f.life.WakeIfWaiting() // the cluster is not stopped: nothing to wake
	f.life.Acquire("tab")  // nothing to wake either
	close(f.cleanHold)
	f.waitFor("Lock", func() bool {
		select {
		case <-locked:
			return true
		default:
			return false
		}
	})
	f.expect("setup a-1-x", "clean a-1-x")
	f.settle()
}

func TestReleaseFollowedByAnImmediateLease(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, true) // spawns the Tick
	f.settle()
	// Whichever came first, a lease that arrives right after must find a cluster that is ready, and the
	// scenario is cleaned if the Tick got there first, or the cluster is kept as it is for a reload.
	f.life.Acquire("tab2")
	f.state("ready")
	f.setup("b-1-x")
	got := f.got()
	if slices.Contains(got, "delete") || slices.Contains(got, "stop") {
		t.Fatal(got)
	}
	f.state("ready")
}

func TestALeaseThatComesBeforeTheTickKeepsTheScenario(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.life.Acquire("tab2") // a reload
	f.advance(31)
	f.is(f.tick(), false, "tick")
	f.expect("setup a-1-x")
}

func TestAReplacedClusterForgetsWhatRanOnIt(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.ClusterReplaced() // a reset
	f.life.Release("tab", true, false)
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.expect("setup a-1-x", "delete", "create spare", "pause") // nothing ran on the new cluster
}

// Many things at once, with the race detector on: nothing hangs, a setup never overlaps a cleanup, and
// the cluster is never stopped or deleted while one runs.
func TestEverythingAtOnceDoesNotDeadlock(t *testing.T) {
	f := newFixture(t)
	var cleaning, cleaned, overlaps, wholeCluster atomic.Int32
	f.life.ParallelSafe = func(string) (bool, string) { return true, "" }
	f.life.CleanScenario = func(_ context.Context, qid string) error {
		cleaning.Add(1)
		time.Sleep(time.Millisecond)
		cleaning.Add(-1)
		cleaned.Add(1)
		return nil
	}
	f.life.StopCluster = func(context.Context) error {
		if cleaning.Load() != 0 {
			wholeCluster.Add(1)
		}
		f.life.Touch()
		return nil
	}
	f.life.DeleteCluster = func(context.Context) error {
		if cleaning.Load() != 0 {
			wholeCluster.Add(1)
		}
		return nil
	}
	var wg sync.WaitGroup
	stop := make(chan struct{})
	run := func(f func(i int)) {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for i := 0; ; i++ {
				select {
				case <-stop:
					return
				default:
					f(i)
				}
			}
		}()
	}
	run(func(i int) {
		f.life.Acquire("tab")
		f.life.Prepare(context.Background(), fmt.Sprintf("s-%d-x", i%3), nil, func() (any, error) {
			if cleaning.Load() != 0 {
				overlaps.Add(1)
			}
			return nil, nil
		})
		f.life.Release("tab", true, i%2 == 0)
		time.Sleep(100 * time.Microsecond) // long enough for a Tick to see it idle
	})
	// Time passes slowly enough for the lease of the tab not to expire between two of its renewals.
	run(func(int) { f.advance(31); f.life.Tick(context.Background()); time.Sleep(time.Millisecond) })
	run(func(int) { f.life.Tick(context.Background()) })
	run(func(int) { f.life.WakeIfWaiting(); f.life.Touch() })
	run(func(int) {
		if f.life.TryLock() {
			if cleaning.Load() != 0 {
				wholeCluster.Add(1)
			}
			f.life.Unlock()
		}
		time.Sleep(50 * time.Microsecond) // or it holds the lock most of the time
	})
	time.Sleep(300 * time.Millisecond)
	close(stop)
	finished := make(chan struct{})
	go func() { wg.Wait(); f.life.Wait(); close(finished) }()
	select {
	case <-finished:
	case <-time.After(10 * time.Second):
		t.Fatal("deadlock")
	}
	if cleaned.Load() == 0 {
		t.Fatal("the fast path was never taken")
	}
	if overlaps.Load() != 0 || wholeCluster.Load() != 0 {
		t.Fatalf("a setup ran during a cleanup %d times; the whole cluster was acted on during one %d times",
			overlaps.Load(), wholeCluster.Load())
	}
}

// What decides is the script that ran, and a verdict of "not safe" stays.
func TestTheVerdictIsTheOneOfTheScriptThatRan(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.canKeep() // the script was edited after it ran, and is not safe now
	f.life.Release("tab", true, false)
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.settle()
	f.expect("setup a-1-x", "clean a-1-x")

	g := newFixture(t)
	g.canKeep()
	g.life.Acquire("tab")
	g.setup("a-1-x")
	g.canKeep("a-1-x") // and the other way round
	g.life.Release("tab", true, false)
	g.advance(31)
	g.tick()
	g.expect("setup a-1-x", "delete", "create spare", "pause")
}

func TestAnUnsafeVerdictIsNotClearedByALaterSafeRun(t *testing.T) {
	f := newFixture(t)
	f.canKeep()
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.canKeep("a-1-x")
	f.setup("a-1-x") // the same scenario again, now safe
	f.life.Release("tab", true, false)
	f.advance(31)
	f.tick()
	f.expect("setup a-1-x", "setup a-1-x", "delete", "create spare", "pause")
}

func TestASetupThatMayHaveLeftThingsUnrecordedReplacesTheCluster(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Untracked() // it failed or was cut short
	f.life.Release("tab", true, false)
	f.advance(31)
	f.tick()
	f.expect("setup a-1-x", "delete", "create spare", "pause")
}

// A check that comes while things are being removed gets the answer it gets during a stop.
func TestTheCheckGuardIsHeldUntilTheCleanupEnds(t *testing.T) {
	f := newFixture(t)
	f.canKeep("a-1-x")
	held := f.guards()
	f.cleanHold = make(chan struct{})
	f.life.Acquire("tab")
	f.setup("a-1-x")
	f.life.Release("tab", true, false)
	f.advance(31)
	f.is(f.tick(), true, "tick")
	f.waitFor("the cleanup", func() bool { return len(f.got()) == 2 })
	f.waitFor("the lock to be handed back", func() bool { return !f.life.Locked() })
	if n := held.Load(); n != 1 {
		t.Fatalf("%d guards held during the cleanup, want 1", n)
	}
	close(f.cleanHold)
	f.waitFor("the guard to be released", func() bool { return held.Load() == 0 })
	f.settle()
}
