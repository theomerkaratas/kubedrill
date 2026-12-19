//go:build audit

package env

import (
	"encoding/json"
	"os"
	"path/filepath"
	"sort"
	"testing"

	"github.com/theomerkaratas/kubedrill/backend/internal/paths"
)

// The classification of every scenario of the repository, for backend/tools/audit_parallel_safe.py, which
// checks it against a real cluster. Not part of the normal tests (build tag audit):
//
//	cd backend && KUBEDRILL_AUDIT_OUT=/tmp/classes.json go test -tags audit -run TestAuditClassification ./internal/env/
func TestAuditClassification(t *testing.T) {
	out := os.Getenv("KUBEDRILL_AUDIT_OUT")
	if out == "" {
		t.Skip("KUBEDRILL_AUDIT_OUT names the file to write")
	}
	root, err := filepath.Abs("../../../questions")
	if err != nil {
		t.Fatal(err)
	}
	e := &Env{cfg: Config{Questions: root}}
	type entry struct {
		ID     string `json:"id"`
		Exam   string `json:"exam"`
		Safe   bool   `json:"safe"`
		Reason string `json:"reason"`
	}
	var all []entry
	for _, q := range paths.ReadIndex(root) {
		if paths.QuestionFile(root, q.ID, "setup.sh") == "" {
			continue
		}
		safe, reason := e.SetupParallelSafe(q.ID)
		all = append(all, entry{q.ID, q.Exam, safe, reason})
	}
	sort.Slice(all, func(i, j int) bool { return all[i].ID < all[j].ID })
	data, _ := json.MarshalIndent(all, "", " ")
	if err := os.WriteFile(out, data, 0o644); err != nil {
		t.Fatal(err)
	}
	safe := 0
	for _, a := range all {
		if a.Safe {
			safe++
		}
	}
	t.Logf("%d scenarios with a setup, %d classified safe", len(all), safe)
}
