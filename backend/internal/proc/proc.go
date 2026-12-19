// Package proc runs a command in a session of its own and keeps watching its process group until
// the command and its output are done.
package proc

import (
	"context"
	"errors"
	"io"
	"os"
	"os/exec"
	"syscall"
	"time"
)

// drainGrace is how long the output may take to end once the group has been killed. Something that
// left the group (its own setsid) and kept the pipe open would otherwise hold Run for good.
const drainGrace = 5 * time.Second

// Run starts cmd in a new session and waits for it, with its output (cmd.Stdout, which also gets
// stderr, as 2>&1). When ctx ends first, the whole process group is killed, including what the
// command started and left holding its output open: exec.CommandContext stops watching once the
// command itself has exited, which would leave such a process running past the deadline. Callers
// tell a timeout from ctx.Err(). Output that is still coming when the command has exited is
// collected for as long as ctx lasts, and for drainGrace after it ends.
func Run(ctx context.Context, cmd *exec.Cmd) error {
	if cmd.SysProcAttr == nil {
		cmd.SysProcAttr = &syscall.SysProcAttr{}
	}
	cmd.SysProcAttr.Setsid = true
	dst := cmd.Stdout
	if dst == nil {
		dst = io.Discard
	}
	r, w, err := os.Pipe()
	if err != nil {
		return err
	}
	defer r.Close()
	cmd.Stdout, cmd.Stderr = w, w
	err = cmd.Start()
	w.Close() // the command has its own copy now
	if err != nil {
		return err
	}

	kill := func() {
		if err := syscall.Kill(-cmd.Process.Pid, syscall.SIGKILL); err != nil && !errors.Is(err, syscall.ESRCH) {
			cmd.Process.Kill()
		}
	}
	collected := make(chan struct{})
	go func() {
		io.Copy(dst, r)
		close(collected)
	}()
	exited := make(chan struct{})
	go func() { // the deadline ends the group, whether the command is still running or only its output is
		select {
		case <-ctx.Done():
			kill()
		case <-exited:
		}
	}()
	waitErr := cmd.Wait() // the pipe is ours, so this returns when the command has exited
	close(exited)

	select {
	case <-collected:
	case <-ctx.Done():
		kill() // in case the watcher had already given up
		select {
		case <-collected:
		case <-time.After(drainGrace):
			r.Close() // whatever holds the pipe is out of reach: stop reading
			<-collected
		}
	}
	return waitErr
}
