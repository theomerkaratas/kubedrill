package proc

import (
	"bytes"
	"context"
	"os"
	"os/exec"
	"path/filepath"
	"testing"
	"time"
)

func TestRunOutputAndExit(t *testing.T) {
	var out bytes.Buffer
	cmd := exec.Command("sh", "-c", "echo hi; exit 3")
	cmd.Stdout = &out
	err := Run(context.Background(), cmd)
	if ee, ok := err.(*exec.ExitError); !ok || ee.ExitCode() != 3 || out.String() != "hi\n" {
		t.Fatalf("%v %q", err, out.String())
	}
}

// The shell exits at once; what it started keeps the output open. The deadline must still end it.
func TestDeadlineKillsWhatOutlivesTheShell(t *testing.T) {
	marker := filepath.Join(t.TempDir(), "survivor with spaces")
	var out bytes.Buffer
	cmd := exec.Command("sh", "-c", `(sleep 2; touch "$1") & echo started`, "sh", marker)
	cmd.Stdout = &out
	ctx, cancel := context.WithTimeout(context.Background(), 300*time.Millisecond)
	defer cancel()
	started := time.Now()
	Run(ctx, cmd)
	if took := time.Since(started); took > time.Second {
		t.Fatalf("took %v to give up", took)
	}
	if ctx.Err() == nil {
		t.Fatal("the deadline did not pass")
	}
	time.Sleep(2500 * time.Millisecond)
	if _, err := os.Stat(marker); err == nil {
		t.Fatal("the background process survived the deadline")
	}
}

// Slow output that ends within the deadline is a success: nothing is cut short.
func TestBackgroundOutputWithinTheDeadline(t *testing.T) {
	var out bytes.Buffer
	cmd := exec.Command("sh", "-c", "(sleep 1; echo late) &")
	cmd.Stdout = &out
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	if err := Run(ctx, cmd); err != nil || out.String() != "late\n" {
		t.Fatalf("%v %q", err, out.String())
	}
}

// Something that leaves the group keeps the pipe open: Run still returns, a few seconds after the deadline.
func TestEscapedHolderOfTheOutputDoesNotHoldRun(t *testing.T) {
	if _, err := exec.LookPath("perl"); err != nil {
		t.Skip("no perl")
	}
	var out bytes.Buffer
	cmd := exec.Command("sh", "-c", `perl -e 'use POSIX; fork() or (POSIX::setsid(), exec("sleep", "30")); ' & echo hi`)
	cmd.Stdout = &out
	ctx, cancel := context.WithTimeout(context.Background(), 300*time.Millisecond)
	defer cancel()
	started := time.Now()
	Run(ctx, cmd)
	if took := time.Since(started); took > drainGrace+3*time.Second {
		t.Fatalf("took %v", took)
	}
	if out.String() != "hi\n" {
		t.Fatalf("%q", out.String())
	}
}
