// Package checker runs a question's check.sh and turns its PASS/FAIL lines into JSON.
package checker

import (
	"bytes"
	"context"
	"errors"
	"fmt"
	"github.com/theomerkaratas/kubedrill/backend/internal/textutil"
	"os"
	"os/exec"
	"strings"
	"syscall"
	"time"
)

const (
	// Timeout is how long a check.sh may run before its process group is killed.
	Timeout = 120 * time.Second
	// LockPath is held (shared) while a check runs, so the env service doesn't stop the cluster under it.
	LockPath = "/run/dind/kubedrill-check.lock"
	// LibPath is sourced before every check.sh.
	LibPath = "/lab/lib.sh"
)

// Check is one PASS:/FAIL: line.
type Check struct {
	OK      bool   `json:"ok"`
	Message string `json:"message"`
	Why     string `json:"why,omitempty"`
	Kind    string `json:"kind,omitempty"`
}

// Result is the response body of POST /api/check/{id}.
type Result struct {
	Passed bool    `json:"passed"`
	Checks []Check `json:"checks"`
	Error  string  `json:"error,omitempty"`
}

func failure(format string, args ...any) Result {
	return Result{Checks: []Check{}, Error: fmt.Sprintf(format, args...)}
}

// Parse reads PASS:/FAIL: lines, each optionally followed by "WHY: <what was found>" and "KIND: constraint".
func Parse(out string) []Check {
	checks := []Check{}
	for _, line := range textutil.SplitLines(out) {
		switch {
		case strings.HasPrefix(line, "PASS: "), strings.HasPrefix(line, "FAIL: "):
			checks = append(checks, Check{OK: line[0] == 'P', Message: line[6:]})
		case len(checks) > 0 && strings.HasPrefix(line, "WHY: "):
			checks[len(checks)-1].Why = textutil.Head(line[5:], 300)
		case len(checks) > 0 && strings.HasPrefix(line, "KIND: "):
			checks[len(checks)-1].Kind = strings.TrimSpace(line[6:])
		}
	}
	return checks
}

// Run runs script under the shared lock. Failures to run it are reported in Result.Error.
func Run(script string) Result {
	return RunWith(script, LockPath, LibPath, Timeout)
}

func RunWith(script, lockPath, lib string, timeout time.Duration) Result {
	lock, err := os.OpenFile(lockPath, os.O_RDWR|os.O_CREATE, 0o666)
	if err != nil {
		return failure("could not open the check lock: %v", err)
	}
	defer lock.Close()
	if err := syscall.Flock(int(lock.Fd()), syscall.LOCK_SH|syscall.LOCK_NB); err != nil {
		if errors.Is(err, syscall.EWOULDBLOCK) {
			return failure("The cluster is stopping. Try again in a moment.")
		}
		return failure("could not take the check lock: %v", err)
	}
	return runLocked(script, lib, timeout)
}

func runLocked(script, lib string, timeout time.Duration) Result {
	// Not tied to the request: a browser that goes away doesn't interrupt a check halfway.
	ctx, cancel := context.WithTimeout(context.Background(), timeout)
	defer cancel()
	var out bytes.Buffer
	cmd := exec.CommandContext(ctx, "bash", "-c", `source "$1"; source "$2"`, "check", lib, script)
	cmd.Stdout, cmd.Stderr = &out, &out // one pipe, as 2>&1
	cmd.SysProcAttr = &syscall.SysProcAttr{Setsid: true}
	cmd.Cancel = func() error { return syscall.Kill(-cmd.Process.Pid, syscall.SIGKILL) }
	cmd.WaitDelay = 5 * time.Second // grandchildren that kept the pipe open

	err := cmd.Run()
	if ctx.Err() != nil {
		return failure("check.sh timed out after %ds", int(timeout.Seconds()))
	}
	var exit *exec.ExitError
	if err != nil && !errors.As(err, &exit) {
		return failure("could not run check.sh: %v", err)
	}

	text := string(bytes.Runes(out.Bytes())) // invalid bytes become U+FFFD, as errors="replace"
	checks := Parse(text)
	if len(checks) == 0 {
		text = textutil.Tail(text, 4000)
		if text == "" {
			text = "check.sh reported no checks"
		}
		return failure("%s", text)
	}
	passed := err == nil
	for _, c := range checks {
		passed = passed && c.OK
	}
	return Result{Passed: passed, Checks: checks}
}
