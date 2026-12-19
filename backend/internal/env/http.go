package env

import (
	"bytes"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"os"
	"time"
)

func reply(w http.ResponseWriter, status int, body any) {
	var buf bytes.Buffer
	enc := json.NewEncoder(&buf)
	enc.SetEscapeHTML(false)
	if err := enc.Encode(body); err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json; charset=utf-8")
	w.WriteHeader(status)
	w.Write(buf.Bytes())
}

type outcome struct {
	OK     bool   `json:"ok"`
	Output string `json:"output"`
}

// Handler serves /api/env/* and /ws/terminal.
func (e *Env) Handler() http.Handler {
	mux := http.NewServeMux()
	mux.HandleFunc("GET /api/env/status", func(w http.ResponseWriter, r *http.Request) { reply(w, 200, e.Life.Status()) })
	mux.HandleFunc("GET /api/env/events", e.events)
	mux.HandleFunc("GET /api/env/usage", e.usage)
	mux.HandleFunc("GET /api/env/disk", e.disk)
	mux.HandleFunc("POST /api/env/cleanup", e.cleanup)
	mux.HandleFunc("POST /api/env/prepare/{id}", e.prepare)
	mux.HandleFunc("POST /api/env/prepare-parallel", e.prepareParallel)
	mux.HandleFunc("POST /api/env/reset", e.reset)
	mux.HandleFunc("POST /api/env/lease/{id}", func(w http.ResponseWriter, r *http.Request) {
		e.Life.Acquire(r.PathValue("id"))
		reply(w, 200, e.Life.Status())
	})
	mux.HandleFunc("POST /api/env/release/{id}", func(w http.ResponseWriter, r *http.Request) {
		q := r.URL.Query()
		e.Life.Release(r.PathValue("id"), q.Get("discard") == "1", q.Get("now") == "1")
		reply(w, 200, map[string]bool{"ok": true})
	})
	mux.HandleFunc("GET /ws/terminal", e.terminal)
	return mux
}

// usage is what the lab's containers use. Read-only: it asks the nested Docker, never the host's.
func (e *Env) usage(w http.ResponseWriter, r *http.Request) {
	var used *Usage
	if code, out := e.run(r.Context(), 30*time.Second, nil, "docker", "stats", "--no-stream", "--no-trunc", "--format", "{{json .}}"); code == 0 {
		used = Summarize(out)
	}
	if used == nil {
		reply(w, http.StatusServiceUnavailable, map[string]string{"error": "No usage to report"})
		return
	}
	w.Header().Set("Cache-Control", "no-store")
	reply(w, http.StatusOK, used)
}

// disk is what the nested Docker keeps, and what a cleanup would remove. Read-only.
func (e *Env) disk(w http.ResponseWriter, r *http.Request) {
	d := e.Disk(r.Context())
	if d == nil {
		reply(w, http.StatusServiceUnavailable, map[string]string{"error": "No disk size to report"})
		return
	}
	w.Header().Set("Cache-Control", "no-store")
	reply(w, http.StatusOK, d)
}

// cleanup removes unused images and stopped containers, never the cluster or the node image.
func (e *Env) cleanup(w http.ResponseWriter, r *http.Request) {
	res, busy, err := e.Cleanup(r.Context())
	switch {
	case busy:
		reply(w, http.StatusConflict, outcome{false, "A setup, an exam or a check is in progress"})
	case err != nil:
		fmt.Fprintf(os.Stderr, "cleanup: %v\n", err)
		reply(w, http.StatusInternalServerError, outcome{false, err.Error()})
	default:
		reply(w, http.StatusOK, res)
	}
}

func (e *Env) prepare(w http.ResponseWriter, r *http.Request) {
	id := r.PathValue("id")
	res, found, busy, err := e.Prepare(r.Context(), id)
	switch {
	case !found:
		reply(w, http.StatusNotFound, outcome{false, "This question has no setup.sh"})
	case busy:
		reply(w, http.StatusConflict, outcome{false, "The environment is busy or not ready"})
	case err != nil && r.Context().Err() != nil:
		// The page gave up waiting. The setup carries on without it.
		reply(w, http.StatusServiceUnavailable, outcome{false, err.Error()})
	case err != nil:
		fmt.Fprintf(os.Stderr, "setup of %s: %v\n", id, err)
		reply(w, http.StatusInternalServerError, outcome{false, err.Error()})
	default:
		reply(w, http.StatusOK, outcome{res.OK, res.Output})
	}
}

func (e *Env) prepareParallel(w http.ResponseWriter, r *http.Request) {
	var body struct {
		IDs []any `json:"ids"`
	}
	bad := func() { reply(w, http.StatusBadRequest, outcome{false, `Expected {"ids": [...]}`}) }
	dec := json.NewDecoder(http.MaxBytesReader(w, r.Body, 1<<20))
	// One document, and nothing but whitespace after it.
	if err := dec.Decode(&body); err != nil || body.IDs == nil {
		bad()
		return
	}
	if _, err := dec.Token(); err != io.EOF {
		bad()
		return
	}
	var ids []string
	for _, v := range body.IDs {
		switch v := v.(type) {
		case string:
			ids = append(ids, v)
		case []any, map[string]any: // not something an id can be
			bad()
			return
		}
	}
	done, busy, err := e.PrepareParallel(r.Context(), ids)
	switch {
	case busy:
		reply(w, http.StatusConflict, outcome{false, "The environment is busy or not ready"})
	case err != nil:
		fmt.Fprintf(os.Stderr, "prepare-parallel: %v\n", err)
		reply(w, http.StatusInternalServerError, outcome{false, err.Error()})
	default:
		reply(w, http.StatusOK, map[string]any{"ok": true, "done": done})
	}
}

func (e *Env) reset(w http.ResponseWriter, r *http.Request) {
	if !e.Reset() {
		reply(w, http.StatusConflict, outcome{false, "The environment is busy"})
		return
	}
	reply(w, http.StatusAccepted, map[string]bool{"ok": true})
}

// events is the status as server-sent events: once on connect, then on every change.
func (e *Env) events(w http.ResponseWriter, r *http.Request) {
	rc := http.NewResponseController(w)
	h := w.Header()
	h.Set("Content-Type", "text/event-stream")
	h.Set("Cache-Control", "no-store")
	h.Set("X-Accel-Buffering", "no") // tells nginx to pass each event on at once
	w.WriteHeader(http.StatusOK)
	rc.Flush()
	e.Life.Updates(r.Context(), 15*time.Second, func(s *Status) error {
		if s == nil {
			if _, err := fmt.Fprint(w, ": keep-alive\n\n"); err != nil {
				return err
			}
			return rc.Flush()
		}
		data, err := json.Marshal(s)
		if err != nil {
			return err
		}
		if _, err := fmt.Fprintf(w, "data: %s\n\n", data); err != nil {
			return err
		}
		return rc.Flush()
	})
}
