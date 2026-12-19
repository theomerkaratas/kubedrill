package paths

import (
	"os"
	"path/filepath"
	"testing"
)

// The repository's own questions: every indexed question resolves, and unsafe ids don't.
func TestRepositoryQuestions(t *testing.T) {
	root, err := filepath.Abs("../../../questions")
	if err != nil {
		t.Fatal(err)
	}
	index := ReadIndex(root)
	if len(index) == 0 {
		t.Fatal("no questions in index.json")
	}
	for _, q := range index {
		if QuestionFile(root, q.ID, "question.md") == "" {
			t.Errorf("%s/question.md does not resolve", q.ID)
		}
	}
	for _, id := range []string{"nope-01-missing", "../etc", "helm-01-../../x", ""} {
		if p := QuestionFile(root, id, "setup.sh"); p != "" {
			t.Errorf("%q resolved to %s", id, p)
		}
	}
}

func TestLayout(t *testing.T) {
	root := t.TempDir()
	write := func(name, body string) {
		p := filepath.Join(root, name)
		os.MkdirAll(filepath.Dir(p), 0o755)
		if err := os.WriteFile(p, []byte(body), 0o644); err != nil {
			t.Fatal(err)
		}
	}
	write("index.json", `[{"id":"pods-01-run","exam":"cka"},{"id":"cka-sim-a-01-x","exam":"cka"},{"id":"helm-02-y","exam":"ckad"},{"id":"bad-01-z","exam":"../x"}]`)
	write("cka/scenarios/pods/pods-01-run/check.sh", "")
	write("cka/exams/cka-sim-a/cka-sim-a-01-x/check.sh", "")
	write("ckad/helm/helm-02-y/check.sh", "")
	write("../x/bad/bad-01-z/check.sh", "")
	for id, want := range map[string]string{
		"pods-01-run":    "cka/scenarios/pods/pods-01-run/check.sh",
		"cka-sim-a-01-x": "cka/exams/cka-sim-a/cka-sim-a-01-x/check.sh",
		"helm-02-y":      "ckad/helm/helm-02-y/check.sh",
		"bad-01-z":       "",
		"unindexed-01-q": "",
	} {
		got := QuestionFile(root, id, "check.sh")
		if want != "" {
			want = filepath.Join(root, want)
		}
		if got != want {
			t.Errorf("%s: got %q, want %q", id, got, want)
		}
	}
	if QuestionFile(root, "pods-01-run", "setup.sh") != "" {
		t.Error("a missing file resolved")
	}
	if QuestionFile(root, "pods-01-run", "..") != "" {
		t.Error("a directory resolved")
	}
}
