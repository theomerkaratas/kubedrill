// Command stack drives a running lab through its web port, the way a browser does, and times it:
// setup and check of one scenario, terminal keystroke echo, and terminals running kubectl side by side.
//
//	go run ./tools/bench/stack -base 127.0.0.1:18089
//
// What it measures is mostly Docker, kubectl and the cluster. Run it against two builds of the lab to
// see what the services themselves add.
package main

import (
	"context"
	"flag"
	"fmt"
	"io"
	"net/http"
	"slices"
	"strings"
	"sync"
	"time"

	"github.com/coder/websocket"
)

var (
	base     = flag.String("base", "127.0.0.1:18089", "host:port of the frontend")
	scenario = flag.String("scenario", "etcd-01-inspect", "scenario for the setup and check timings")
	rounds   = flag.Int("rounds", 5, "setups and checks")
	echoes   = flag.Int("echoes", 300, "keystrokes for the echo latency")
	shells   = flag.Int("shells", 8, "terminals that run kubectl at once")
	loops    = flag.Int("loops", 15, "kubectl calls per terminal")
)

func must(err error) {
	if err != nil {
		panic(err)
	}
}

func percentile(d []time.Duration, p float64) time.Duration {
	s := slices.Clone(d)
	slices.Sort(s)
	return s[min(len(s)-1, int(float64(len(s))*p))]
}

func summary(name string, d []time.Duration) {
	fmt.Printf("%-34s n=%-4d p50 %8.1f ms  p95 %8.1f ms  max %8.1f ms\n", name, len(d),
		float64(percentile(d, .5).Microseconds())/1000, float64(percentile(d, .95).Microseconds())/1000,
		float64(slices.Max(d).Microseconds())/1000)
}

type session struct{ cookie string }

func (s session) post(path string) (int, string, time.Duration) {
	req, _ := http.NewRequest("POST", "http://"+*base+path, nil)
	req.Header.Set("Cookie", s.cookie)
	req.Header.Set("Origin", "http://"+*base)
	start := time.Now()
	res, err := http.DefaultClient.Do(req)
	must(err)
	defer res.Body.Close()
	body, _ := io.ReadAll(res.Body)
	return res.StatusCode, string(body), time.Since(start)
}

func signIn() session {
	email := fmt.Sprintf("bench-%d@example.com", time.Now().UnixNano())
	body := fmt.Sprintf(`{"email":%q,"password":"benchmark-password"}`, email)
	res, err := http.Post("http://"+*base+"/api/auth/signup", "application/json", strings.NewReader(body))
	must(err)
	defer res.Body.Close()
	if res.StatusCode != 201 {
		panic(fmt.Sprint("signup: ", res.StatusCode))
	}
	for _, c := range res.Cookies() {
		return session{c.Name + "=" + c.Value}
	}
	panic("no cookie")
}

func (s session) terminal() *websocket.Conn {
	ctx, cancel := context.WithTimeout(context.Background(), 20*time.Second)
	defer cancel()
	c, _, err := websocket.Dial(ctx, "ws://"+*base+"/ws/terminal", &websocket.DialOptions{
		HTTPHeader: http.Header{"Cookie": {s.cookie}, "Origin": {"http://" + *base}}})
	must(err)
	return c
}

// tryReadUntil returns once the output contains want.
func tryReadUntil(c *websocket.Conn, want string, timeout time.Duration) error {
	ctx, cancel := context.WithTimeout(context.Background(), timeout)
	defer cancel()
	var got strings.Builder
	for !strings.Contains(got.String(), want) {
		_, data, err := c.Read(ctx)
		if err != nil {
			return fmt.Errorf("waiting for %q (got %q): %w", want, got.String(), err)
		}
		got.Write(data)
	}
	return nil
}

func readUntil(c *websocket.Conn, want string, timeout time.Duration) {
	must(tryReadUntil(c, want, timeout))
}

// shell opens a terminal and waits for its prompt. The service frees the slot of a terminal that was
// just closed a moment after the close, so a refusal for being full (1013) is tried again for a while.
func (s session) shell() *websocket.Conn {
	var err error
	for range 50 {
		c := s.terminal()
		if err = tryReadUntil(c, "#", 30*time.Second); err == nil {
			return c
		}
		c.CloseNow()
		if websocket.CloseStatus(err) != websocket.StatusTryAgainLater {
			break
		}
		time.Sleep(100 * time.Millisecond)
	}
	panic(err)
}

func main() {
	flag.Parse()
	s := signIn()
	var setups, checks []time.Duration
	for range *rounds {
		code, body, took := s.post("/api/env/prepare/" + *scenario)
		if code != 200 || !strings.Contains(body, `"ok":true`) && !strings.Contains(body, `"ok": true`) {
			panic(fmt.Sprint("prepare: ", code, body))
		}
		setups = append(setups, took)
		code, _, took = s.post("/api/check/" + *scenario)
		if code != 200 {
			panic(fmt.Sprint("check: ", code))
		}
		checks = append(checks, took)
	}
	summary("setup (reset nodes + setup.sh)", setups)
	summary("check (unsolved scenario)", checks)

	// A keystroke goes to the page's socket, through env to the pty, and comes back as the tty's echo.
	c := s.shell()
	var echo []time.Duration
	for i := range *echoes {
		mark := string(rune('a' + i%26))
		start := time.Now()
		must(c.Write(context.Background(), websocket.MessageBinary, []byte(mark)))
		readUntil(c, mark, 5*time.Second)
		echo = append(echo, time.Since(start))
	}
	summary("terminal keystroke echo", echo)
	c.CloseNow()

	var wg sync.WaitGroup
	start := time.Now()
	for i := range *shells {
		wg.Add(1)
		go func() {
			defer wg.Done()
			c := s.shell()
			defer c.CloseNow()
			cmd := fmt.Sprintf("for i in $(seq %d); do kubectl get nodes -o name >/dev/null; done; echo FIN$((100+%d))\n", *loops, i)
			must(c.Write(context.Background(), websocket.MessageBinary, []byte(cmd)))
			readUntil(c, fmt.Sprintf("FIN%d", 100+i), 5*time.Minute)
		}()
	}
	wg.Wait()
	fmt.Printf("%-34s %d terminals x %d kubectl calls: %.1f s\n", "terminals side by side", *shells, *loops, time.Since(start).Seconds())
}
