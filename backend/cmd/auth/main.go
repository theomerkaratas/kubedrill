// Command auth serves the accounts and sessions API on :8000.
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

	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/theomerkaratas/kubedrill/backend/internal/auth"
)

// connect waits for the database, which may still be starting, and fails after a minute.
func connect(ctx context.Context, url string) (*pgxpool.Pool, error) {
	cfg, err := pgxpool.ParseConfig(url)
	if err != nil {
		return nil, err
	}
	cfg.MinConns, cfg.MaxConns = 1, 10
	var last error
	for range 60 {
		pool, err := pgxpool.NewWithConfig(ctx, cfg)
		if err == nil {
			if err = pool.Ping(ctx); err == nil {
				return pool, nil
			}
			pool.Close()
		}
		last = err
		select {
		case <-ctx.Done():
			return nil, ctx.Err()
		case <-time.After(time.Second):
		}
	}
	return nil, last
}

func main() {
	url := os.Getenv("DATABASE_URL")
	if url == "" {
		log.Fatal("auth: DATABASE_URL is not set")
	}
	ctx, stop := signal.NotifyContext(context.Background(), syscall.SIGTERM, os.Interrupt)
	defer stop()

	db, err := connect(ctx, url)
	if err != nil {
		log.Fatalf("auth: database: %v", err)
	}
	defer db.Close()
	srv, err := auth.New(ctx, db)
	if err != nil {
		log.Fatalf("auth: %v", err)
	}
	// Only the frontend (nginx) may say which client a request came from, in X-Real-IP.
	srv.TrustProxy(os.Getenv("TRUSTED_PROXY"))

	httpSrv := &http.Server{Addr: ":8000", Handler: srv.Handler(),
		ReadHeaderTimeout: 10 * time.Second, ReadTimeout: 30 * time.Second, IdleTimeout: 120 * time.Second}
	drained := make(chan struct{})
	go func() {
		defer close(drained)
		<-ctx.Done()
		shutdown, cancel := context.WithTimeout(context.Background(), 10*time.Second)
		defer cancel()
		httpSrv.Shutdown(shutdown)
	}()
	if err := httpSrv.ListenAndServe(); !errors.Is(err, http.ErrServerClosed) {
		db.Close()
		log.Fatalf("auth: %v", err)
	}
	// ListenAndServe returns as soon as the listener is closed: wait until the requests in flight
	// are done before the deferred db.Close takes the pool away from them.
	<-drained
}
