package content

import (
	"os"
	"path/filepath"
	"strings"
	"testing"
)

const node = "kindest/node:v1.35.0"

func pack(changes map[string]any) Manifest {
	m := Manifest{ContentVersion: "0.13.0", Format: float64(1),
		Requires: map[string]any{"lab": "0.13.0", "nodeImages": []any{node}}}
	for k, v := range changes {
		switch k {
		case "contentVersion":
			m.ContentVersion = v
		case "format":
			m.Format = v
		case "requires":
			m.Requires = v
		}
	}
	return m
}

func refused(t *testing.T, m Manifest, lab, image string) string {
	t.Helper()
	err := Check(m, lab, image, Formats)
	if err == nil {
		t.Fatal("expected the pack to be refused")
	}
	return err.Error()
}

func TestCheck(t *testing.T) {
	for _, c := range []struct {
		name string
		m    Manifest
		lab  string
	}{
		{"a matching pack", pack(nil), "0.13.0"},
		{"a newer lab runs an older pack", pack(nil), "0.20.1"},
		{"versions compare as numbers", pack(map[string]any{"requires": map[string]any{"lab": "0.9.0"}}), "0.10.0"},
		{"nothing required", pack(map[string]any{"requires": map[string]any{}}), "0.1.0"},
	} {
		if err := Check(c.m, c.lab, node, Formats); err != nil {
			t.Errorf("%s: %v", c.name, err)
		}
	}
	if m := refused(t, pack(map[string]any{"format": float64(2)}), "0.13.0", node); !strings.Contains(m, "format 2") || !strings.Contains(m, "update.sh") {
		t.Error(m)
	}
	if err := Check(pack(nil), "2.0.0", node, []int{2}); err == nil || !strings.Contains(err.Error(), "no longer runs") {
		t.Errorf("a dropped format: %v", err)
	}
	if m := refused(t, pack(nil), "0.12.9", node); !strings.Contains(m, "need lab 0.13.0") {
		t.Error(m)
	}
	if m := refused(t, pack(map[string]any{"requires": map[string]any{"lab": "0.10.0"}}), "0.9.0", node); !strings.Contains(m, "need lab") {
		t.Error(m)
	}
	if m := refused(t, pack(nil), "0.13.0", "kindest/node:v1.36.0"); !strings.Contains(m, "kindest/node:v1.35.0") {
		t.Error(m)
	}
	refused(t, Manifest{ContentVersion: "0.13.0"}, "0.13.0", node)
	refused(t, Manifest{Format: float64(1)}, "0.13.0", node)
	refused(t, pack(map[string]any{"format": true}), "0.13.0", node)
	refused(t, pack(map[string]any{"contentVersion": "latest"}), "0.13.0", node)

	// "requires" is an object or nothing: a list with requirements in it must not let a pack through.
	refused(t, pack(map[string]any{"requires": []any{map[string]any{"lab": "99.0.0"}}}), "0.13.0", node)
	refused(t, pack(map[string]any{"requires": "lab 99.0.0"}), "0.13.0", node)
	for _, nothing := range []any{nil, []any{}, "", false, float64(0)} {
		if err := Check(pack(map[string]any{"requires": nothing}), "0.1.0", "anything", Formats); err != nil {
			t.Errorf("requires %v: %v", nothing, err)
		}
	}
}

func TestLoadAndVerify(t *testing.T) {
	root := t.TempDir()
	if _, err := Load(root); err == nil || !strings.Contains(err.Error(), "no manifest.json") {
		t.Errorf("no manifest: %v", err)
	}
	manifest := filepath.Join(root, "manifest.json")
	for _, body := range []string{"{nope", "[]"} {
		os.WriteFile(manifest, []byte(body), 0o644)
		if _, err := Load(root); err == nil {
			t.Errorf("%s was accepted", body)
		}
	}
	os.WriteFile(manifest, []byte(`{"contentVersion":"0.13.0","format":1,"requires":{"lab":"0.13.0","nodeImages":["`+node+`"]}}`), 0o644)
	m, err := Verify(root, "0.13.0", node)
	if err != nil || m.ContentVersion != "0.13.0" {
		t.Fatalf("%v %v", m, err)
	}
	if _, err := Verify(root, "0.12.0", node); err == nil {
		t.Error("an old lab was accepted")
	}
}

func TestTheRepositoryPackFitsThisLab(t *testing.T) {
	version, err := LabVersion("../../../VERSION")
	if err != nil {
		t.Fatal(err)
	}
	data, _ := os.ReadFile("../../env/Dockerfile")
	image := ""
	for _, line := range strings.Split(string(data), "\n") {
		if _, v, ok := strings.Cut(line, "NODE_IMAGE="); ok {
			image = strings.TrimSpace(strings.TrimSuffix(strings.TrimSpace(v), "\\"))
		}
	}
	if image == "" {
		t.Skip("NODE_IMAGE is not in the Dockerfile")
	}
	if _, err := Verify("../../../questions", version, image); err != nil {
		t.Fatal(err)
	}
}

func withAliases(a any) Manifest {
	m := pack(nil)
	m.Aliases = a
	return m
}

func TestAliasMap(t *testing.T) {
	ids := []string{"pods-01-new", "pods-02-other"}
	got, errs := AliasMap(withAliases(map[string]any{"pods-01-old": "pods-01-new"}), ids)
	if len(errs) > 0 || Resolve(got, "pods-01-old") != "pods-01-new" || Resolve(got, "pods-02-other") != "pods-02-other" {
		t.Fatalf("%v %v", got, errs)
	}
	for _, nothing := range []any{nil, map[string]any{}} {
		if got, errs := AliasMap(withAliases(nothing), ids); len(errs) > 0 || len(got) > 0 {
			t.Errorf("%v: %v %v", nothing, got, errs)
		}
	}
	for name, c := range map[string]struct {
		aliases any
		want    string
	}{
		"a missing target":         {map[string]any{"pods-01-old": "pods-09-gone"}, "not in index.json"},
		"a chain":                  {map[string]any{"pods-00-a": "pods-00-b", "pods-00-b": "pods-01-new"}, "a chain"},
		"a cycle":                  {map[string]any{"pods-00-a": "pods-00-b", "pods-00-b": "pods-00-a"}, "a cycle"},
		"itself":                   {map[string]any{"pods-00-a": "pods-00-a"}, "points at itself"},
		"an id still in use":       {map[string]any{"pods-02-other": "pods-01-new"}, "still in index.json"},
		"a target that isn't text": {map[string]any{"pods-00-a": 3.0}, "must map to an id"},
		"an invalid id":            {map[string]any{"../x": "pods-01-new"}, "not a valid question id"},
		"a list":                   {[]any{"pods-00-a"}, "not an object"},
	} {
		if _, errs := AliasMap(withAliases(c.aliases), ids); len(errs) == 0 || !strings.Contains(errs[0].Error(), c.want) {
			t.Errorf("%s: %v", name, errs)
		}
	}
	// Without an index only the shape is checked.
	if _, errs := AliasMap(withAliases(map[string]any{"pods-00-a": "pods-09-gone"}), nil); len(errs) > 0 {
		t.Error(errs)
	}
}

func TestVerifyRefusesBadAliases(t *testing.T) {
	root := t.TempDir()
	os.WriteFile(filepath.Join(root, "index.json"), []byte(`[{"id":"pods-01-new","exam":"cka","title":"t"}]`), 0o644)
	write := func(aliases string) {
		body := `{"contentVersion":"0.13.0","format":1,"requires":{"lab":"0.13.0"},"aliases":` + aliases + `}`
		os.WriteFile(filepath.Join(root, "manifest.json"), []byte(body), 0o644)
	}
	write(`{"pods-01-old":"pods-01-new"}`)
	if _, err := Verify(root, "0.13.0", node); err != nil {
		t.Fatal(err)
	}
	write(`{"pods-01-old":"pods-09-gone"}`)
	if _, err := Verify(root, "0.13.0", node); err == nil || !strings.Contains(err.Error(), "pods-09-gone") {
		t.Errorf("a missing target was accepted: %v", err)
	}
}
