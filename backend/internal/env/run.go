package env

import (
	"bytes"
	"context"
	"errors"
	"fmt"
	"github.com/theomerkaratas/kubedrill/backend/internal/proc"
	"os/exec"
	"strings"
	"sync"
	"time"
)

// Runner runs a command to the end and returns its exit code and its output (stdout and stderr
// together). onLine, if not nil, sees each line as it is written. A command that outlives timeout is
// killed with everything it started and ends with code 124.
type Runner func(ctx context.Context, timeout time.Duration, onLine func(string), name string, args ...string) (int, string)

// lineWriter collects what is written and tells onLine about every complete line.
type lineWriter struct {
	mu     sync.Mutex
	all    bytes.Buffer
	line   bytes.Buffer
	onLine func(string)
}

func (w *lineWriter) Write(p []byte) (int, error) {
	w.mu.Lock()
	defer w.mu.Unlock()
	w.all.Write(p)
	if w.onLine == nil {
		return len(p), nil
	}
	for _, b := range p {
		if b == '\n' {
			w.flushLocked()
		} else {
			w.line.WriteByte(b)
		}
	}
	return len(p), nil
}

func (w *lineWriter) flushLocked() {
	w.onLine(strings.TrimSpace(string(bytes.Runes(w.line.Bytes()))))
	w.line.Reset()
}

func (w *lineWriter) finish() string {
	w.mu.Lock()
	defer w.mu.Unlock()
	if w.onLine != nil && w.line.Len() > 0 {
		w.flushLocked()
	}
	return string(bytes.Runes(w.all.Bytes())) // invalid bytes become U+FFFD
}

// NotStarted is the exit code of a command that could not be started at all (no such program, no
// process left), which is different from one that ran and failed, even with code 127.
const NotStarted = -1000

// Exec is the Runner that starts real processes, each in a session of its own.
func Exec(ctx context.Context, timeout time.Duration, onLine func(string), name string, args ...string) (int, string) {
	ctx, cancel := context.WithTimeout(ctx, timeout)
	defer cancel()
	cmd := exec.Command(name, args...) // stdin is /dev/null
	out := &lineWriter{onLine: onLine}
	cmd.Stdout, cmd.Stderr = out, out // one pipe, as 2>&1

	err := proc.Run(ctx, cmd)
	text := out.finish()
	if errors.Is(ctx.Err(), context.DeadlineExceeded) {
		return 124, fmt.Sprintf("timed out after %ds", int(timeout.Seconds()))
	}
	if ctx.Err() != nil {
		return -1, "cancelled: " + ctx.Err().Error()
	}
	var exit *exec.ExitError
	switch {
	case err == nil:
		return 0, text
	case errors.As(err, &exit):
		return exit.ExitCode(), text
	default:
		return NotStarted, err.Error()
	}
}
