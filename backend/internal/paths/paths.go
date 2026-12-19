// Package paths finds a question's files: <root>/<exam>/<category>/<id>/<name>.
//
// CKA is split further, like its menu: <root>/cka/scenarios/... and <root>/cka/exams/...
// The exam comes from index.json, the category from the id ("<category>-<number>-<slug>").
package paths

import (
	"encoding/json"
	"os"
	"path/filepath"
	"regexp"
	"slices"
	"strings"
)

// Root is where the questions volume is mounted.
const Root = "/questions"

var (
	questionID = regexp.MustCompile(`^([a-zA-Z0-9][a-zA-Z0-9_-]*?)-[0-9]+-[a-zA-Z0-9_-]+$`)
	examName   = regexp.MustCompile(`^[a-z0-9]+$`)
)

func categoryDir(exam, category string) string {
	if exam == "cka" {
		kind := "scenarios"
		if strings.HasPrefix(category, "cka-sim-") {
			kind = "exams"
		}
		return filepath.Join(exam, kind, category)
	}
	return filepath.Join(exam, category)
}

// QuestionFile is the path of a file of a question in root's index, or "" if there is no such file.
func QuestionFile(root, qid, name string) string {
	match := questionID.FindStringSubmatch(qid)
	if match == nil {
		return ""
	}
	exam := ""
	for _, q := range ReadIndex(root) {
		if q.ID == qid {
			exam = q.Exam
			break
		}
	}
	if !examName.MatchString(exam) {
		return ""
	}
	path := filepath.Join(root, categoryDir(exam, match[1]), qid, name)
	if info, err := os.Stat(path); err != nil || !info.Mode().IsRegular() {
		return ""
	}
	return path
}

// Question is the part of an index.json entry the backend uses.
type Question struct {
	ID    string `json:"id"`
	Title string `json:"title"`
	Exam  string `json:"exam"`
	// Needs lists what a scenario needs from the lab beyond the control plane. "worker": a second node.
	// Optional, and old labs ignore it (manifest format 1).
	Needs []string `json:"needs,omitempty"`
}

// NeedsWorker says whether the scenario can only run in the full lab, with its worker node.
func (q Question) NeedsWorker() bool { return slices.Contains(q.Needs, "worker") }

// Find returns the entry of qid in index.
func Find(index []Question, qid string) (Question, bool) {
	i := slices.IndexFunc(index, func(q Question) bool { return q.ID == qid })
	if i < 0 {
		return Question{}, false
	}
	return index[i], true
}

// ReadIndex returns the questions in root/index.json, or nil if it can't be read.
func ReadIndex(root string) []Question {
	data, err := os.ReadFile(filepath.Join(root, "index.json"))
	if err != nil {
		return nil
	}
	var index []Question
	if json.Unmarshal(data, &index) != nil {
		return nil
	}
	return index
}
