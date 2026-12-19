package checker

import (
	"encoding/json"
	"net/http"

	"github.com/theomerkaratas/kubedrill/backend/internal/paths"
)

// Handler serves POST /api/check/{id}.
func Handler(questions string) http.Handler {
	mux := http.NewServeMux()
	mux.HandleFunc("POST /api/check/{id}", func(w http.ResponseWriter, r *http.Request) {
		script := paths.QuestionFile(questions, r.PathValue("id"), "check.sh")
		if script == "" {
			reply(w, http.StatusNotFound, failure("This question has no check.sh"))
			return
		}
		reply(w, http.StatusOK, Run(script))
	})
	return mux
}

func reply(w http.ResponseWriter, status int, body Result) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)
	json.NewEncoder(w).Encode(body)
}
