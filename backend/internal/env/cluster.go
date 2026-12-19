package env

import (
	"cmp"
	"context"
	"errors"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"slices"
	"strings"
	"sync/atomic"
	"syscall"
	"time"

	"github.com/theomerkaratas/kubedrill/backend/internal/content"
	"github.com/theomerkaratas/kubedrill/backend/internal/textutil"
)

// Config is where an Env finds things. Production uses Defaults.
type Config struct {
	NodeImage string
	Cluster   string // the kind cluster's name; its nodes are <Cluster>-control-plane and so on
	// Nodes is 2 (a control plane and a worker, the full lab) or 1 (a schedulable control plane, LAB_NODES=1).
	Nodes int

	Questions  string // the questions volume
	LabDir     string // lib.sh, kind.yaml, kind-single.yaml, bin/helm, VERSION
	MarkerDir  string // in the Docker volume, so the markers survive a restart of this service
	CheckLock  string // shared with the checker
	APIPollGap time.Duration

	// MaxTerminals: every terminal is a `docker exec bash` in the control plane, so there is a ceiling.
	MaxTerminals int
	SetupTimeout time.Duration
	// Terminal returns the command that is a terminal. Tests replace it.
	Terminal func() *exec.Cmd
}

// Defaults is what the container runs with.
func Defaults(nodeImage string) Config {
	return Config{NodeImage: nodeImage, Cluster: "cka", Nodes: 2, Questions: "/questions", LabDir: "/lab",
		MarkerDir: "/var/lib/docker", CheckLock: "/run/dind/kubedrill-check.lock",
		APIPollGap: 3 * time.Second, MaxTerminals: 8, SetupTimeout: 600 * time.Second}
}

// ParseNodes reads LAB_NODES: empty or 2 is the full lab, 1 is the single-node lab.
func ParseNodes(s string) (int, error) {
	switch strings.TrimSpace(s) {
	case "", "2":
		return 2, nil
	case "1":
		return 1, nil
	}
	return 0, fmt.Errorf("LAB_NODES must be 1 or 2, not %q", s)
}

func (e *Env) nodes() int { return cmp.Or(e.cfg.Nodes, 2) }

// kindConfig is the file the cluster is created from.
func (e *Env) kindConfig() string {
	if e.nodes() == 1 {
		return filepath.Join(e.cfg.LabDir, "kind-single.yaml")
	}
	return filepath.Join(e.cfg.LabDir, "kind.yaml")
}

// nodesMarker records how many nodes the cluster in the Docker volume was created with.
func (e *Env) nodesMarker() string { return filepath.Join(e.cfg.MarkerDir, "kubedrill-nodes") }

// clusterNodes is the node count of the existing cluster. A cluster from before the marker had two.
func (e *Env) clusterNodes() int {
	if data, err := os.ReadFile(e.nodesMarker()); err == nil && strings.TrimSpace(string(data)) == "1" {
		return 1
	}
	return 2
}

// Env is the lab cluster and what is done to it.
type Env struct {
	cfg  Config
	run  Runner
	Life *Lifecycle
	base context.Context

	terminals atomic.Int32
}

// New wires an Env. run is Exec in production.
func New(base context.Context, cfg Config, run Runner, log func(string)) *Env {
	e := &Env{cfg: cfg, run: run, base: base}
	e.Life = NewLifecycle(base, Hooks{
		StopCluster: e.stopCluster, StartCluster: e.startCluster, DeleteCluster: e.deleteCluster,
		CreateSpare: e.createSpare, PauseSpare: e.pauseSpare, CheckGuard: e.checkGuard,
	}, Options{Log: log, Nodes: cfg.Nodes})
	return e
}

func (e *Env) controlPlane() string { return e.cfg.Cluster + "-control-plane" }

// stoppedMarker lists the containers that were running when the cluster was stopped for being idle.
func (e *Env) stoppedMarker() string { return filepath.Join(e.cfg.MarkerDir, "kubedrill-stopped") }

// deletedMarker is present after the cluster was deleted because its scenario was left.
func (e *Env) deletedMarker() string { return filepath.Join(e.cfg.MarkerDir, "kubedrill-deleted") }

// warmMarker lists the containers of a fresh cluster that is waiting, paused, for the next scenario.
func (e *Env) warmMarker() string { return filepath.Join(e.cfg.MarkerDir, "kubedrill-warm") }

func tail(s string, n int) error { return errors.New(textutil.Tail(s, n)) }

func (e *Env) kubectl(ctx context.Context, timeout time.Duration, args ...string) (int, string) {
	return e.run(ctx, timeout, nil, "docker", append([]string{"exec", e.controlPlane(), "kubectl",
		"--kubeconfig=/etc/kubernetes/admin.conf"}, args...)...)
}

func (e *Env) clusterLabel() string { return "label=io.x-k8s.kind.cluster=" + e.cfg.Cluster }

func (e *Env) stopCluster(ctx context.Context) error {
	code, out := e.run(ctx, 30*time.Second, nil, "docker", "ps", "--format", "{{.Names}}")
	if code != 0 {
		return tail(out, 500)
	}
	names := strings.Fields(out)
	if len(names) == 0 {
		return nil
	}
	if err := os.WriteFile(e.stoppedMarker(), []byte(strings.Join(names, "\n")), 0o644); err != nil {
		return err
	}
	if code, out = e.run(ctx, 180*time.Second, nil, "docker", append([]string{"stop", "-t", "30"}, names...)...); code != 0 {
		return tail(out, 500)
	}
	return nil
}

func removeIfExists(paths ...string) error {
	for _, p := range paths {
		if err := os.Remove(p); err != nil && !errors.Is(err, os.ErrNotExist) {
			return err
		}
	}
	return nil
}

func (e *Env) deleteCluster(ctx context.Context) error {
	if code, out := e.run(ctx, 180*time.Second, nil, "kind", "delete", "cluster", "--name", e.cfg.Cluster); code != 0 {
		return tail(out, 500)
	}
	if err := removeIfExists(e.stoppedMarker(), e.warmMarker()); err != nil {
		return err
	}
	return os.WriteFile(e.deletedMarker(), nil, 0o644)
}

func (e *Env) createSpare(ctx context.Context) error {
	if err := e.createCluster(ctx, "warming"); err != nil {
		return err
	}
	// Let it settle completely, so nothing is left half started when it is paused.
	e.Life.Step("Waiting for the nodes and system pods")
	for _, what := range [][]string{{"nodes", "--all"}, {"pods", "--all", "-n", "kube-system"}} {
		args := append([]string{"wait", "--for=condition=Ready"}, what...)
		if code, out := e.kubectl(ctx, 200*time.Second, append(args, "--timeout=180s")...); code != 0 {
			return tail(out, 500)
		}
	}
	return os.Remove(e.deletedMarker())
}

func (e *Env) pauseSpare(ctx context.Context) error {
	code, out := e.run(ctx, 30*time.Second, nil, "docker", "ps", "--format", "{{.Names}}", "--filter", e.clusterLabel())
	names := strings.Fields(out)
	if code != 0 || len(names) == 0 {
		if strings.TrimSpace(out) == "" {
			return errors.New("no containers to pause")
		}
		return tail(out, 500)
	}
	if err := os.WriteFile(e.warmMarker(), []byte(strings.Join(names, "\n")), 0o644); err != nil {
		return err
	}
	if code, out = e.run(ctx, 60*time.Second, nil, "docker", append([]string{"pause"}, names...)...); code != 0 {
		e.run(ctx, 60*time.Second, nil, "docker", append([]string{"unpause"}, names...)...)
		if err := os.Remove(e.warmMarker()); err != nil {
			return err
		}
		return tail(out, 500)
	}
	return nil
}

// controlPlaneFirst orders node names so that the control plane comes first.
func (e *Env) controlPlaneFirst(names []string) []string {
	names = slices.Clone(names)
	cp := e.controlPlane()
	slices.SortStableFunc(names, func(a, b string) int { return boolInt(a != cp) - boolInt(b != cp) })
	return names
}

func boolInt(b bool) int {
	if b {
		return 1
	}
	return 0
}

func (e *Env) resumeSpare(ctx context.Context) error {
	data, err := os.ReadFile(e.warmMarker())
	if err != nil {
		return err
	}
	e.Life.Step("Waking up the fresh environment")
	for _, name := range e.controlPlaneFirst(strings.Fields(string(data))) {
		code, out := e.run(ctx, 60*time.Second, nil, "docker", "unpause", name)
		if code != 0 {
			// Not paused any more, for example after Docker itself was restarted.
			code, out = e.run(ctx, 120*time.Second, nil, "docker", "start", name)
		}
		if code != 0 {
			return fmt.Errorf("could not wake %s: %s", name, textutil.Tail(out, 500))
		}
	}
	if !e.waitForAPI(ctx, 80) {
		return errors.New("The waiting environment did not wake up. Use Reset cluster to get a new one.")
	}
	if code, out := e.kubectl(ctx, 140*time.Second, "wait", "--for=condition=Ready", "nodes", "--all", "--timeout=120s"); code != 0 {
		return tail(out, 500)
	}
	return os.Remove(e.warmMarker())
}

// startCluster starts what stopCluster stopped, or creates a new cluster after deleteCluster.
func (e *Env) startCluster(ctx context.Context) error {
	if exists(e.deletedMarker()) {
		if err := e.createCluster(ctx, "starting"); err != nil {
			return err
		}
		return os.Remove(e.deletedMarker())
	}
	if exists(e.warmMarker()) {
		return e.resumeSpare(ctx)
	}
	names := []string{e.controlPlane()}
	if data, err := os.ReadFile(e.stoppedMarker()); err == nil {
		names = strings.Fields(string(data))
	} else if !errors.Is(err, os.ErrNotExist) {
		return err
	}
	// The control plane first, so the nodes get their addresses back in the same order.
	for _, name := range e.controlPlaneFirst(names) {
		e.Life.Step("Starting node " + name)
		if code, out := e.run(ctx, 120*time.Second, nil, "docker", "start", name); code != 0 {
			return fmt.Errorf("could not start %s: %s", name, textutil.Tail(out, 500))
		}
	}
	if e.waitForAPI(ctx, 80) {
		if err := e.installHelm(ctx); err != nil {
			return err
		}
		return removeIfExists(e.stoppedMarker())
	}
	return errors.New("The cluster was started, but its API server did not become ready. " +
		"Nothing was deleted. Restart the env service to try again, or use Reset cluster.")
}

func exists(path string) bool {
	_, err := os.Stat(path)
	return err == nil
}

func (e *Env) waitForAPI(ctx context.Context, attempts int) bool {
	e.Life.Step("Waiting for the Kubernetes API server")
	started := time.Now()
	reported := started
	for range attempts {
		if e.clusterHealthy(ctx) {
			e.Life.Step(fmt.Sprintf("API server is ready (took %.0fs)", time.Since(started).Seconds()))
			return true
		}
		if now := time.Now(); now.Sub(reported) >= 15*time.Second {
			reported = now
			e.Life.Step(fmt.Sprintf("API server is not answering yet (%.0fs)", now.Sub(started).Seconds()))
		}
		select {
		case <-time.After(e.cfg.APIPollGap):
		case <-ctx.Done():
			return false
		}
	}
	e.Life.Step(fmt.Sprintf("API server did not answer after %.0fs", time.Since(started).Seconds()))
	return false
}

func (e *Env) clusterHealthy(ctx context.Context) bool {
	code, _ := e.kubectl(ctx, 15*time.Second, "get", "--raw=/readyz")
	return code == 0
}

// checkGuard takes the lock that keeps checks out, without waiting. nil: a check is running.
func (e *Env) checkGuard() func() {
	f, err := os.OpenFile(e.cfg.CheckLock, os.O_RDWR|os.O_CREATE, 0o666)
	if err != nil {
		e.Life.Step(fmt.Sprintf("Could not open the check lock: %v", err))
		return nil
	}
	if err := syscall.Flock(int(f.Fd()), syscall.LOCK_EX|syscall.LOCK_NB); err != nil {
		f.Close()
		if !errors.Is(err, syscall.EWOULDBLOCK) {
			e.Life.Step(fmt.Sprintf("Could not take the check lock: %v", err))
		}
		return nil
	}
	return func() { f.Close() }
}

func (e *Env) createCluster(ctx context.Context, state string) error {
	e.Life.SetState(state, "Creating the cluster (the first run downloads ~1 GB)")
	e.Life.Step("Deleting the old cluster, if there is one")
	e.run(ctx, 600*time.Second, nil, "kind", "delete", "cluster", "--name", e.cfg.Cluster)

	// kind reports each step when it begins, " • Preparing nodes 📦 ...", and when it ends, " ✓ Preparing nodes 📦"
	progress := func(line string) {
		if strings.HasPrefix(line, "•") || strings.HasPrefix(line, "✓") || strings.HasPrefix(line, "✗") {
			e.Life.Step(line)
		}
	}
	code, out := e.run(ctx, 900*time.Second, progress, "kind", "create", "cluster", "--name", e.cfg.Cluster,
		"--image", e.cfg.NodeImage, "--config", e.kindConfig(), "--wait", "180s")
	if code != 0 {
		return tail(out, 2000)
	}
	if err := os.WriteFile(e.nodesMarker(), []byte(fmt.Sprint(e.nodes())), 0o644); err != nil {
		return err
	}
	e.Life.SetState(state, "Installing terminal tools")
	if code, out := e.installTools(ctx); code != 0 {
		fmt.Fprintf(os.Stderr, "warning: could not install terminal tools:\n%s\n", out)
	}
	return e.installHelm(ctx)
}

const toolsScript = `
cat >> /root/.bashrc <<'EOF'
export KUBECONFIG=/etc/kubernetes/admin.conf
alias k=kubectl
source <(kubectl completion bash)
complete -o default -F __start_kubectl k
EOF
apt-get update -qq && apt-get install -y -qq vim bash-completion less >/dev/null &&
echo 'source /usr/share/bash-completion/bash_completion' | cat - /root/.bashrc > /tmp/rc && mv /tmp/rc /root/.bashrc
`

func (e *Env) installTools(ctx context.Context) (int, string) {
	return e.run(ctx, 240*time.Second, nil, "docker", "exec", e.controlPlane(), "bash", "-c", toolsScript)
}

func (e *Env) installHelm(ctx context.Context) error {
	code, out := e.run(ctx, 600*time.Second, nil, "docker", "cp", filepath.Join(e.cfg.LabDir, "bin/helm"),
		e.controlPlane()+":/usr/local/bin/helm")
	if code != 0 {
		return fmt.Errorf("could not install helm on the control plane: %s", out)
	}
	return nil
}

// stopReturnedNodes stops the nodes Docker started again when it restarted itself, if the cluster
// is meant to be off. It leaves the markers alone (they say how to bring the cluster back), and
// paused nodes paused.
func (e *Env) stopReturnedNodes(ctx context.Context) error {
	code, out := e.run(ctx, 30*time.Second, nil, "docker", "ps", "--format", "{{.Names}}", "--filter", "status=running",
		"--filter", e.clusterLabel())
	if code != 0 {
		return tail(out, 500)
	}
	names := strings.Fields(out)
	if len(names) == 0 {
		return nil
	}
	e.Life.Step(fmt.Sprintf("Docker started the cluster again by itself, stopping %s", strings.Join(names, ", ")))
	if code, out = e.run(ctx, 180*time.Second, nil, "docker", append([]string{"stop", "-t", "30"}, names...)...); code != 0 {
		return tail(out, 500)
	}
	return nil
}

// verifyContent refuses questions that this lab can't run.
func (e *Env) verifyContent() error {
	version, err := content.LabVersion(filepath.Join(e.cfg.LabDir, "VERSION"))
	if err != nil {
		return err
	}
	m, err := content.Verify(e.cfg.Questions, version, e.cfg.NodeImage)
	if err != nil {
		return err
	}
	e.Life.Step(fmt.Sprintf("Questions %v (format %v)", m.ContentVersion, m.Format))
	return nil
}

// Boot brings the cluster to where the markers say it was, or creates it.
func (e *Env) Boot(ctx context.Context) {
	func() {
		e.Life.Lock()
		defer e.Life.Unlock()
		if err := e.boot(ctx); err != nil {
			e.Life.SetState("error", err.Error())
		}
	}()
	// A lease that came while the lock was held could not wake the cluster.
	e.Life.WakeIfWaiting()
}

func (e *Env) boot(ctx context.Context) error {
	if err := e.verifyContent(); err != nil {
		return err
	}
	dockerUp := false
	for range 60 {
		if code, _ := e.run(ctx, 10*time.Second, nil, "docker", "info"); code == 0 {
			dockerUp = true
			break
		}
		select {
		case <-time.After(time.Second):
		case <-ctx.Done():
			return ctx.Err()
		}
	}
	if !dockerUp {
		return errors.New("Docker did not start. Is the container privileged?")
	}

	// LAB_NODES changed since the cluster was made: it has the wrong nodes, so it is replaced.
	if _, clusters := e.run(ctx, 600*time.Second, nil, "kind", "get", "clusters"); slices.Contains(strings.Fields(clusters), e.cfg.Cluster) &&
		e.clusterNodes() != e.nodes() {
		e.Life.SetState("starting", fmt.Sprintf("LAB_NODES changed: replacing the %d-node cluster", e.clusterNodes()))
		if err := e.createCluster(ctx, "starting"); err != nil {
			return err
		}
		if err := removeIfExists(e.stoppedMarker(), e.deletedMarker(), e.warmMarker()); err != nil {
			return err
		}
		e.Life.SetState("ready", "")
		return nil
	}

	var away []string
	for _, m := range []struct{ path, detail string }{
		{e.deletedMarker(), Deleted},
		{e.warmMarker(), "A fresh environment is waiting for your next scenario."},
		{e.stoppedMarker(), "Stopped to save CPU and memory. It starts again with your next scenario."},
	} {
		if exists(m.path) {
			away = append(away, m.detail)
		}
	}
	if len(away) > 0 {
		if !e.Life.InUse() {
			if err := e.stopReturnedNodes(ctx); err != nil {
				return err
			}
		}
		e.Life.SetState("stopped", away[0])
		return nil
	}

	_, clusters := e.run(ctx, 600*time.Second, nil, "kind", "get", "clusters")
	if slices.Contains(strings.Fields(clusters), e.cfg.Cluster) {
		e.Life.SetState("starting", "Waiting for the existing cluster")
		e.run(ctx, 600*time.Second, nil, "sh", "-c", "docker start $(docker ps -aq --filter "+e.clusterLabel()+")")
		if e.waitForAPI(ctx, 40) {
			if err := e.installHelm(ctx); err != nil {
				return err
			}
			e.Life.SetState("ready", "")
			return nil
		}
	}
	if err := e.createCluster(ctx, "starting"); err != nil {
		return err
	}
	e.Life.SetState("ready", "")
	return nil
}

// Reset replaces the cluster with a new one. It answers at once and does the work in the background.
// False: the environment is busy.
func (e *Env) Reset() bool {
	if !e.Life.TryLock() {
		return false
	}
	e.Life.SetState("starting", "Resetting the cluster")
	e.Life.Spawn(func() {
		defer e.Life.Unlock()
		if err := e.createCluster(e.base, "starting"); err != nil {
			e.Life.SetState("error", err.Error())
			return
		}
		if err := removeIfExists(e.stoppedMarker(), e.deletedMarker(), e.warmMarker()); err != nil {
			e.Life.SetState("error", err.Error())
			return
		}
		e.Life.Touch()
		e.Life.SetState("ready", "")
	})
	return true
}
