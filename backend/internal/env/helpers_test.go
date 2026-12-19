package env

import (
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
)

// A docker that runs what it is asked to run on this machine instead of in a container, and a kubectl
// that only writes down what it was asked: enough to run lib.sh and the shared helpers for real.
const fakeDockerSh = `#!/bin/sh
[ "$1" = exec ] || exit 0
shift
while [ $# -gt 0 ]; do case $1 in -i) shift ;; -e) shift 2 ;; *) break ;; esac; done
node=$1; shift
# Only the control plane is this machine. Anything meant for another node is not run at all.
[ "$node" = cka-control-plane ] || { echo "$node $*" >> "$KD_LOG"; exit 0; }
if [ "$1" = kubectl ]; then
  shift
  echo "kubectl $*" >> "$KD_LOG"
  cat > /dev/null
  [ -z "$KD_KUBECTL_FAILS" ]
  exit
fi
if [ -n "$KD_DOCKER_FAILS" ] && [ "$3" = kd ]; then exit 1; fi
exec "$@"
`

type shell struct {
	t    *testing.T
	dir  string
	env  []string
	lib  string
	home string
}

func newShell(t *testing.T) *shell {
	t.Helper()
	if _, err := exec.LookPath("bash"); err != nil {
		t.Skip("no bash")
	}
	dir := t.TempDir()
	os.MkdirAll(filepath.Join(dir, "bin"), 0o755)
	if err := os.WriteFile(filepath.Join(dir, "bin", "docker"), []byte(fakeDockerSh), 0o755); err != nil {
		t.Fatal(err)
	}
	lib, _ := filepath.Abs("../../lib.sh")
	shared, _ := filepath.Abs("../../../questions/_shared")
	return &shell{t: t, dir: dir, lib: lib, home: shared, env: []string{
		"PATH=" + filepath.Join(dir, "bin") + ":" + os.Getenv("PATH"),
		"KD_LOG=" + filepath.Join(dir, "log"),
		"KD_FOOTPRINT=" + filepath.Join(dir, "footprint"),
	}}
}

// run runs a script that has sourced lib.sh and, with the names given, the shared helpers.
func (s *shell) run(script string, helpers ...string) (string, int) {
	s.t.Helper()
	pre := "source " + s.lib + "\n"
	for _, h := range helpers {
		pre += "source " + filepath.Join(s.home, h) + "\n"
	}
	cmd := exec.Command("bash", "-c", pre+script)
	cmd.Env = append(os.Environ(), s.env...)
	out, err := cmd.CombinedOutput()
	code := 0
	if exit, ok := err.(*exec.ExitError); ok {
		code = exit.ExitCode()
	} else if err != nil {
		s.t.Fatal(err)
	}
	return string(out), code
}

func (s *shell) read(name string) string {
	data, _ := os.ReadFile(filepath.Join(s.dir, name))
	return string(data)
}

func TestHelpersDoNothingOutsideASetup(t *testing.T) {
	s := newShell(t)
	f := filepath.Join(s.dir, "course", "f")
	out, code := s.run(`set -e
kd_record "dir /x"; kd_own namespace demo
echo hello | put ` + f + `
unset KUBEDRILL_SCENARIO`)
	if code != 0 {
		t.Fatalf("%d %s", code, out)
	}
	if got, _ := os.ReadFile(f); string(got) != "hello\n" {
		t.Errorf("put must still write the file: %q", got)
	}
	if _, err := os.Stat(filepath.Join(s.dir, "footprint")); err == nil {
		t.Error("nothing is recorded outside a setup")
	}
	if s.read("log") != "" {
		t.Errorf("kubectl must not be called: %q", s.read("log"))
	}
}

func TestHelpersRecordWhatASetupCreates(t *testing.T) {
	s := newShell(t)
	course := filepath.Join(s.dir, "course")
	out, code := s.run(`set -e
export KUBEDRILL_SCENARIO=pods-01-run
kd_own namespace demo
kd_own namespace demo
kd_own pv demo-pv
echo hello | put ` + course + `/a/f
echo hello | put ` + course + `/a/f`)
	if code != 0 {
		t.Fatalf("%d %s", code, out)
	}
	if got := s.read("log"); got != strings.Repeat("kubectl label namespace demo kubedrill.io/scenario=pods-01-run --overwrite\n", 2)+
		"kubectl label pv demo-pv kubedrill.io/scenario=pods-01-run --overwrite\n" {
		t.Errorf("%q", got)
	}
	want := "namespace demo\npv demo-pv\nfile " + course + "/a/f\n"
	if got := s.read("footprint/pods-01-run"); got != want {
		t.Errorf("each line once, in order: got %q, want %q", got, want)
	}
}

func TestSharedHelpersRecordNamespacesAndDirectories(t *testing.T) {
	for _, helpers := range []string{"learn.sh", "netpol.sh", "troubleshoot.sh", "volumes.sh"} {
		t.Run(helpers, func(t *testing.T) {
			s := newShell(t)
			dir := filepath.Join(s.dir, "course", "x")
			script := "set -eo pipefail\nexport KUBEDRILL_SCENARIO=pods-01-run\nfresh_ns demo\n"
			if helpers == "learn.sh" {
				script += "fresh_dir " + dir + "\n"
			}
			if helpers == "volumes.sh" {
				script += "host_pv demo-pv fast 1Gi\n"
			}
			out, code := s.run(script, helpers)
			if code != 0 {
				t.Fatalf("%d %s", code, out)
			}
			recorded := s.read("footprint/pods-01-run")
			if !strings.Contains(recorded, "namespace demo\n") || !strings.Contains(s.read("log"), "label namespace demo kubedrill.io/scenario=pods-01-run") {
				t.Errorf("the namespace: %q %q", recorded, s.read("log"))
			}
			if helpers == "learn.sh" {
				if _, err := os.Stat(dir); err != nil {
					t.Error("fresh_dir must still make the directory")
				}
				if !strings.Contains(recorded, "dir "+dir+"\n") {
					t.Errorf("the directory: %q", recorded)
				}
			}
			if helpers == "volumes.sh" && !strings.Contains(recorded, "pv demo-pv\n") {
				t.Errorf("the volume: %q", recorded)
			}
		})
	}
}

// Recording is never a reason for a setup to fail: not when the control plane can't be written to, and not
// when kubectl refuses the label (for example for an id too long to be a label value).
func TestRecordingNeverFailsASetup(t *testing.T) {
	s := newShell(t)
	s.env = append(s.env, "KD_DOCKER_FAILS=1", "KD_KUBECTL_FAILS=1")
	out, code := s.run(`set -eo pipefail
export KUBEDRILL_SCENARIO=pods-01-run
kd_record "dir /x"
kd_own namespace demo
echo hi | put `+filepath.Join(s.dir, "f")+`
echo reached`, "learn.sh")
	if code != 0 || !strings.Contains(out, "reached") {
		t.Fatalf("%d %s", code, out)
	}
}

// A questions pack newer than the lab it runs on has helpers that call lib.sh functions the lab doesn't have.
func TestSharedHelpersWorkWithALabWithoutRecording(t *testing.T) {
	s := newShell(t)
	dir := filepath.Join(s.dir, "x")
	out, code := s.run(`set -eo pipefail
unset -f kd_record kd_own
export KUBEDRILL_SCENARIO=pods-01-run
fresh_ns demo
fresh_dir `+dir, "learn.sh")
	if code != 0 {
		t.Fatalf("%d %s", code, out)
	}
	if _, err := os.Stat(dir); err != nil {
		t.Error(err)
	}
}

// The id comes from the directory of setup.sh, through the command the env service runs.
func TestRunSetupNamesTheScenario(t *testing.T) {
	s := newShell(t)
	setup := filepath.Join(s.dir, "cka", "pods", "pods-01-run", "setup.sh")
	os.MkdirAll(filepath.Dir(setup), 0o755)
	os.WriteFile(setup, []byte("echo \"scenario=$KUBEDRILL_SCENARIO\"\nkd_own namespace demo\n"), 0o644)
	cmd := exec.Command("bash", "-c", strings.Replace(runSetup, "/lab/lib.sh", s.lib, 1), "setup", setup)
	cmd.Env = append(os.Environ(), s.env...)
	out, err := cmd.CombinedOutput()
	if err != nil || !strings.Contains(string(out), "scenario=pods-01-run") {
		t.Fatalf("%v %s", err, out)
	}
	if !strings.Contains(s.read("log"), "kubedrill.io/scenario=pods-01-run") {
		t.Errorf("%q", s.read("log"))
	}
}

// The Go side and lib.sh have to agree on where the lists are and on the label.
func TestGoAndLibShAgreeOnTheNames(t *testing.T) {
	data, err := os.ReadFile("../../lib.sh")
	if err != nil {
		t.Fatal(err)
	}
	for _, want := range []string{"KD_FOOTPRINT=${KD_FOOTPRINT:-" + FootprintDir + "}", ScenarioLabel + "=$KUBEDRILL_SCENARIO"} {
		if !strings.Contains(string(data), want) {
			t.Errorf("lib.sh has no %q", want)
		}
	}
}
