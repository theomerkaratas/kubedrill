// Command env owns the lab cluster and serves its API and the terminal on :8000.
package main

import (
	"context"
	"errors"
	"log"
	"net/http"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/theomerkaratas/kubedrill/backend/internal/env"
)

func main() {
	image := os.Getenv("NODE_IMAGE")
	if image == "" {
		log.Fatal("env: NODE_IMAGE is not set")
	}
	ctx, stop := signal.NotifyContext(context.Background(), syscall.SIGTERM, os.Interrupt)
	defer stop()

	cfg := env.Defaults(image)
	nodes, err := env.ParseNodes(os.Getenv("LAB_NODES"))
	if err != nil {
		log.Fatalf("env: %v", err)
	}
	cfg.Nodes = nodes

	e := env.New(ctx, cfg, env.Exec, func(line string) { log.Print(line) })
	go e.Boot(ctx)
	go e.Life.Watch(ctx, 5*time.Second)

	srv := &http.Server{Addr: ":8000", Handler: e.Handler(), ReadHeaderTimeout: 10 * time.Second}
	go func() {
		<-ctx.Done()
		// The event streams and terminals end with their connections.
		srv.Close()
	}()
	if err := srv.ListenAndServe(); !errors.Is(err, http.ErrServerClosed) {
		log.Fatalf("env: %v", err)
	}
}
