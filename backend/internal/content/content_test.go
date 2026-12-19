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
