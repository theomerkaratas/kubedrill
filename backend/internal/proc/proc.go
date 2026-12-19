// Package proc runs a command in a session of its own and keeps watching its process group until
// the command and its output are done.
package proc

import (
	"context"
	"errors"
	"os/exec"
	"syscall"
)

// Run starts cmd in a new session and waits for it, with its output. When ctx ends first, the
// whole process group is killed, including what the command started and left holding its output
// open: exec.CommandContext stops watching once the command itself has exited, which would leave
// such a process running past the deadline. Callers tell a timeout from ctx.Err().
func Run(ctx context.Context, cmd *exec.Cmd) error {
	if cmd.SysProcAttr == nil {
		cmd.SysProcAttr = &syscall.SysProcAttr{}
	}
	cmd.SysProcAttr.Setsid = true
	if err := cmd.Start(); err != nil {
		return err
	}
	finished := make(chan struct{})
	watched := make(chan struct{})
	go func() {
		defer close(watched)
		select {
		case <-ctx.Done():
			if err := syscall.Kill(-cmd.Process.Pid, syscall.SIGKILL); err != nil && !errors.Is(err, syscall.ESRCH) {
				cmd.Process.Kill()
			}
		case <-finished:
		}
	}()
	err := cmd.Wait() // returns when the command has exited and its output has reached EOF
	close(finished)
	<-watched
	return err
}
