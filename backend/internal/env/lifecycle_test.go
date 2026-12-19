package env

import (
	"context"
	"errors"
	"fmt"
	"reflect"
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
		DeleteCluster: func(context.Context) error { f.call("delete"); return nil },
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

func TestAScenarioIsCleanedInPlaceWhenTheClusterCanBeKept(t *testing.T) {
	f := newFixture(t)
	f.life.Recycle = func(_ context.Context, interrupted func() bool) bool {
		f.call("recycle")
		f.is(interrupted(), false, "somebody waits")
		return true
	}
	f.leaveScenario()
	f.is(f.tick(), true, "tick")
	f.expect("recycle", "pause")
	f.state("stopped")
	if !strings.Contains(f.life.Detail(), "waiting for your next scenario") {
		t.Fatal(f.life.Detail())
	}
	// And the next scenario wakes it like any paused cluster.
	f.life.Acquire("tab")
	f.life.Wait()
	f.expect("recycle", "pause", "start")
	f.state("ready")
}

func TestACleanedClusterGoesStraightToWhoeverWaits(t *testing.T) {
	f := newFixture(t)
	f.life.Recycle = func(_ context.Context, interrupted func() bool) bool {
		f.call("recycle")
		f.life.Acquire("next") // the next scenario is opened while it is cleaned
		f.is(interrupted(), true, "somebody waits")
		return true
	}
	f.leaveScenario()
	f.is(f.tick(), true, "tick")
	f.expect("recycle")
	f.state("ready")
	f.is(f.life.Locked(), false, "locked")
	_, ok, err := f.life.Prepare(context.Background(), "a-1-x", nil, func() (any, error) { return nil, nil })
	if !ok || err != nil {
		t.Fatalf("the next setup can start at once: ok=%v err=%v", ok, err)
	}
}

func TestAClusterThatCannotBeKeptIsReplaced(t *testing.T) {
	f := newFixture(t)
	f.life.Recycle = func(context.Context, func() bool) bool { f.call("recycle"); return false }
	f.leaveScenario()
	f.is(f.tick(), true, "tick")
	f.expect("recycle", "delete", "create spare", "pause")
	f.state("stopped")
}

func TestOnlyALeftScenarioIsCleanedUp(t *testing.T) {
	f := newFixture(t)
	f.life.Recycle = func(context.Context, func() bool) bool { f.call("recycle"); return true }
	f.openAndLeave() // an exam, or a tab that went away: the cluster is only stopped
	f.is(f.tick(), true, "tick")
	f.expect("stop")
	f.state("stopped")
}

func TestAnErrorFromTheCleanupKeepsNothingBack(t *testing.T) {
	f := newFixture(t)
	f.life.Recycle = func(context.Context, func() bool) bool { return false }
	f.spareErr = errors.New("no")
	f.leaveScenario()
	f.tick()
	f.expect("delete", "create spare")
	f.state("stopped")
	if f.life.Detail() != Deleted {
		t.Fatal(f.life.Detail())
	}
}
