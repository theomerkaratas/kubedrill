package env

import (
	"context"
	"encoding/json"
	"fmt"
	"net/http"
	"os"
	"os/exec"
	"strconv"
	"strings"
	"syscall"
	"time"

	"github.com/coder/websocket"
	"github.com/creack/pty"
)

// The terminal protocol, spoken with the page on ws://<host>/ws/terminal:
//
//	server -> client  binary frame: terminal output
//	client -> server  binary frame: keystrokes
//	client -> server  text frame:   {"type":"resize","cols":N,"rows":N}
const (
	readLimit    = 4 << 20
	pingEvery    = 30 * time.Second
	pingTimeout  = 15 * time.Second
	closeBusy    = websocket.StatusTryAgainLater // 1013: the lab refuses more terminals
	outputBuffer = 64 * 1024
	// inputQueue is how many messages of input may wait for a shell that is not reading.
	inputQueue = 64
)

func (e *Env) terminalCommand() *exec.Cmd {
	if e.cfg.Terminal != nil {
		return e.cfg.Terminal()
	}
	return exec.Command("docker", "exec", "-it", "-e", "TERM=xterm-256color", "-w", "/root", e.controlPlane(), "bash")
}

// takeTerminal reserves one of the terminals, or says there is none left.
func (e *Env) takeTerminal() bool {
	for {
		n := e.terminals.Load()
		if int(n) >= e.cfg.MaxTerminals {
			return false
		}
		if e.terminals.CompareAndSwap(n, n+1) {
			return true
		}
	}
}

func resizeOf(data []byte) (rows, cols uint16, ok bool) {
	var m struct {
		Type string `json:"type"`
		Cols any    `json:"cols"`
		Rows any    `json:"rows"`
	}
	if json.Unmarshal(data, &m) != nil || m.Type != "resize" {
		return 0, 0, false
	}
	cols, ok1 := resizeSize(m.Cols)
	rows, ok2 := resizeSize(m.Rows)
	return rows, cols, ok1 && ok2
}

// terminal is a shell in the control plane, on a pseudo-terminal, for as long as the socket is open.
func (e *Env) terminal(w http.ResponseWriter, r *http.Request) {
	// nginx already refused other origins and hosts, and reaches this service by its own name,
	// which would never match the page's Origin.
	c, err := websocket.Accept(w, r, &websocket.AcceptOptions{InsecureSkipVerify: true, CompressionMode: websocket.CompressionDisabled})
	if err != nil {
		return // Accept has answered
	}
	c.SetReadLimit(readLimit)
	if e.Life.State() != "ready" { // not while a setup is still changing the cluster
		c.Close(websocket.StatusNormalClosure, "")
		return
	}
	if !e.takeTerminal() {
		c.Close(closeBusy, "Too many terminals are open")
		return
	}
	defer e.terminals.Add(-1)

	cmd := e.terminalCommand()
	ptmx, err := pty.StartWithSize(cmd, &pty.Winsize{Rows: 24, Cols: 80})
	if err != nil {
		fmt.Fprintf(os.Stderr, "terminal: %v\n", err)
		c.Close(websocket.StatusInternalError, "could not start the terminal")
		return
	}
	ctx, cancel := context.WithCancel(context.Background())
	// A shell that stops reading fills the pty, and a write to it blocks. creack/pty makes the
	// descriptor blocking (it calls File.Fd), so a write deadline is no way out. What ends the write is
	// the shell going away: when the page is gone (ctx ends) its process group is killed, and with
	// every slave descriptor closed the blocked write returns.
	killed := make(chan struct{})
	go func() {
		defer close(killed)
		<-ctx.Done()
		syscall.Kill(-cmd.Process.Pid, syscall.SIGKILL)
		cmd.Process.Kill()
	}()
	pumped := make(chan struct{})
	go func() { // terminal output to the page, until the shell ends
		defer close(pumped)
		buf := make([]byte, outputBuffer)
		for {
			n, err := ptmx.Read(buf)
			if n > 0 {
				if werr := c.Write(ctx, websocket.MessageBinary, buf[:n]); werr != nil {
					cancel()
					return
				}
			}
			if err != nil {
				c.Close(websocket.StatusNormalClosure, "")
				return
			}
		}
	}()
	go func() { // the page that stops answering is gone
		t := time.NewTicker(pingEvery)
		defer t.Stop()
		for {
			select {
			case <-ctx.Done():
				return
			case <-t.C:
				pctx, stop := context.WithTimeout(ctx, pingTimeout)
				err := c.Ping(pctx)
				stop()
				if err != nil {
					cancel()
					c.CloseNow()
					return
				}
			}
		}
	}()
	defer func() {
		cancel()
		<-killed // the signals are sent before the shell is reaped, so its pid cannot have been reused
		cmd.Wait()
		ptmx.Close()
		c.CloseNow()
		<-pumped
	}()

	// Input is written by a goroutine of its own, so that this loop keeps reading the page (and sees it
	// leave) even while the shell is not taking what it was sent.
	input := make(chan []byte, inputQueue)
	written := make(chan struct{})
	go func() {
		defer close(written)
		for data := range input {
			if _, err := ptmx.Write(data); err != nil {
				cancel()
				return
			}
		}
	}()
	defer func() {
		cancel()
		<-written // the kill above makes a blocked write return
	}()
	for {
		kind, data, err := c.Read(ctx)
		if err != nil {
			close(input)
			return
		}
		switch kind {
		case websocket.MessageBinary:
			e.Life.Touch()
			select {
			case input <- data:
			default: // the shell has not read what it was sent for a long time
				close(input)
				c.Close(websocket.StatusTryAgainLater, "The terminal is not reading its input")
				return
			}
		case websocket.MessageText:
			if rows, cols, ok := resizeOf(data); ok {
				pty.Setsize(ptmx, &pty.Winsize{Rows: rows, Cols: cols})
			}
		}
	}
}

// resizeSize reads a terminal size sent as a number or as a whole decimal integer in a string, like
// Python's int("100"): "100px" is not one.
func resizeSize(v any) (uint16, bool) {
	var f float64
	switch v := v.(type) {
	case float64:
		f = v
	case string:
		n, err := strconv.Atoi(strings.TrimSpace(v))
		if err != nil {
			return 0, false
		}
		f = float64(n)
	default:
		return 0, false
	}
	if f < 0 || f > 65535 {
		return 0, false
	}
	return uint16(f), true
}

// resizeNumber says whether a size given as a string is accepted.
func resizeNumber(v string) bool {
	_, ok := resizeSize(v)
	return ok
}
