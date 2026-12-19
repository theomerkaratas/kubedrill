// Package content checks that the questions (their own image) fit the lab that is about to run them.
//
// The questions are scripts that run as root against the lab, and they lean on its helpers
// (lib.sh, the shared files in questions/_shared, the tools on the node image). So every pack
// carries questions/manifest.json:
//
//	contentVersion       the version of the pack, shown to people
//	format               the contract with the lab. Bumped when a change to lib.sh, to the helpers
//	                     or to the node image could break questions that are already written
//	requires.lab         the oldest lab that can run it
//	requires.nodeImages  the node images its scenarios were written for
//	aliases              optional, {"old-id": "new-id"}: a renamed question keeps its saved progress
//	                     and its old URL. Targets must be in index.json; no chains, no cycles
//
// The lab names the formats it can run in Formats. A pack it can't run is refused with a
// message, instead of failing in the middle of a scenario.
package content

import (
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"regexp"
	"slices"
	"sort"
	"strconv"
	"strings"

	"github.com/theomerkaratas/kubedrill/backend/internal/paths"
)

// Formats are the pack formats this lab runs.
var Formats = []int{1}

// VersionPath is where the image carries the lab's version.
const VersionPath = "/lab/VERSION"

var semver = regexp.MustCompile(`^\d+\.\d+\.\d+$`)

// Manifest is questions/manifest.json.
type Manifest struct {
	ContentVersion any `json:"contentVersion"`
	Format         any `json:"format"`
	Requires       any `json:"requires"`
	Aliases        any `json:"aliases"`
}

func versionTuple(v any) ([3]int, error) {
	text, ok := v.(string)
	if !ok || !semver.MatchString(text) {
		return [3]int{}, fmt.Errorf("%v is not a version like 1.2.3", quote(v))
	}
	var t [3]int
	for i, part := range strings.Split(text, ".") {
		t[i], _ = strconv.Atoi(part)
	}
	return t, nil
}

func quote(v any) string {
	if s, ok := v.(string); ok {
		return strconv.Quote(s)
	}
	return fmt.Sprint(v)
}

// Load reads the manifest in root.
func Load(root string) (Manifest, error) {
	path := filepath.Join(root, "manifest.json")
	data, err := os.ReadFile(path)
	if errors.Is(err, os.ErrNotExist) {
		return Manifest{}, fmt.Errorf("The questions have no manifest.json (%s). They are not a pack this lab can run.", path)
	}
	if err != nil {
		return Manifest{}, fmt.Errorf("Could not read %s: %w", path, err)
	}
	var m Manifest
	if err := json.Unmarshal(data, &m); err != nil {
		var object map[string]any
		if json.Unmarshal(data, &object) != nil && json.Valid(data) {
			return Manifest{}, fmt.Errorf("%s is not an object", path)
		}
		return Manifest{}, fmt.Errorf("Could not read %s: %w", path, err)
	}
	return m, nil
}

// Check returns an error, saying what to do, unless the pack fits this lab.
func Check(m Manifest, labVersion, nodeImage string, formats []int) error {
	if _, err := versionTuple(m.ContentVersion); err != nil {
		return err
	}
	version := m.ContentVersion.(string)
	format, ok := m.Format.(float64)
	if !ok || format != float64(int(format)) {
		return errors.New("The questions pack has no format number.")
	}
	if !slices.Contains(formats, int(format)) {
		want := make([]string, len(formats))
		for i, f := range formats {
			want[i] = strconv.Itoa(f)
		}
		if int(format) > slices.Max(formats) {
			return fmt.Errorf("Questions %s use format %d; this lab (%s) runs format %s. Update the lab: run update.sh.",
				version, int(format), labVersion, strings.Join(want, ", "))
		}
		return fmt.Errorf("Questions %s use format %d, which this lab (%s) no longer runs (format %s). Use a newer questions pack.",
			version, int(format), labVersion, strings.Join(want, ", "))
	}
	requires, err := requiresObject(m.Requires)
	if err != nil {
		return err
	}
	if oldest, present := requires["lab"]; present && oldest != nil {
		need, err := versionTuple(oldest)
		if err != nil {
			return err
		}
		have, err := versionTuple(labVersion)
		if err != nil {
			return err
		}
		if slices.Compare(need[:], have[:]) > 0 {
			return fmt.Errorf("Questions %s need lab %s or newer; this is %s. Run update.sh.", version, oldest, labVersion)
		}
	}
	if images, present := requires["nodeImages"]; present && images != nil {
		list, _ := images.([]any)
		var names []string
		found := false
		for _, img := range list {
			s := fmt.Sprint(img)
			names = append(names, s)
			found = found || s == nodeImage
		}
		if !found {
			return fmt.Errorf("Questions %s are written for the node image %s; this lab runs %s.",
				version, strings.Join(names, ", "), nodeImage)
		}
	}
	return nil
}

// requiresObject is the "requires" of a manifest: an object, or nothing at all. Like the Python
// `manifest.get("requires") or {}`, null, false, 0, "" and [] count as nothing.
func requiresObject(v any) (map[string]any, error) {
	switch v := v.(type) {
	case nil:
		return nil, nil
	case map[string]any:
		return v, nil
	case bool:
		if !v {
			return nil, nil
		}
	case float64:
		if v == 0 {
			return nil, nil
		}
	case string:
		if v == "" {
			return nil, nil
		}
	case []any:
		if len(v) == 0 {
			return nil, nil
		}
	}
	return nil, errors.New("The questions pack's \"requires\" is not an object.")
}

var questionID = regexp.MustCompile(`^[a-zA-Z0-9][a-zA-Z0-9_-]*-[0-9]+-[a-zA-Z0-9_-]+$`)

// AliasMap is the "aliases" of a manifest: old question id -> current id. A missing key, null and {}
// all mean no aliases. ids are the ids in index.json; when it is nil the targets are not looked up.
// Every problem found is returned, one line each.
func AliasMap(m Manifest, ids []string) (map[string]string, []error) {
	switch raw := m.Aliases.(type) {
	case nil:
		return nil, nil
	case map[string]any:
		known := map[string]bool{}
		for _, id := range ids {
			known[id] = true
		}
		out := map[string]string{}
		var errs []error
		keys := make([]string, 0, len(raw))
		for k := range raw {
			keys = append(keys, k)
		}
		sort.Strings(keys)
		for _, old := range keys {
			target, ok := raw[old].(string)
			switch {
			case !ok:
				errs = append(errs, fmt.Errorf("aliases: %s must map to an id (a string), not %v", quote(old), quote(raw[old])))
				continue
			case !questionID.MatchString(old):
				errs = append(errs, fmt.Errorf("aliases: %s is not a valid question id", quote(old)))
				continue
			case !questionID.MatchString(target):
				errs = append(errs, fmt.Errorf("aliases: %s -> %s: the target is not a valid question id", old, quote(target)))
				continue
			case old == target:
				errs = append(errs, fmt.Errorf("aliases: %s points at itself", old))
				continue
			}
			out[old] = target
		}
		for _, old := range keys {
			target, ok := out[old]
			if !ok {
				continue
			}
			if _, chained := out[target]; chained {
				kind := "a chain: point it at the final id"
				if out[target] == old {
					kind = "a cycle"
				}
				errs = append(errs, fmt.Errorf("aliases: %s -> %s -> %s is %s", old, target, out[target], kind))
			}
			if ids != nil {
				if known[old] {
					errs = append(errs, fmt.Errorf("aliases: %s is still in index.json, so it is not an old id", old))
				}
				if !known[target] {
					errs = append(errs, fmt.Errorf("aliases: %s -> %s: %s is not in index.json", old, target, target))
				}
			}
		}
		return out, errs
	default:
		return nil, []error{errors.New("The questions pack's \"aliases\" is not an object.")}
	}
}

// Resolve is the current id of a question: the id itself, unless it was renamed.
func Resolve(aliases map[string]string, id string) string {
	if target, ok := aliases[id]; ok {
		return target
	}
	return id
}

// Verify returns the manifest of the pack in root, after checking it.
func Verify(root, labVersion, nodeImage string) (Manifest, error) {
	m, err := Load(root)
	if err != nil {
		return m, err
	}
	if err := Check(m, labVersion, nodeImage, Formats); err != nil {
		return m, err
	}
	var ids []string
	for _, q := range paths.ReadIndex(root) {
		ids = append(ids, q.ID)
	}
	if _, errs := AliasMap(m, ids); len(errs) > 0 {
		return m, fmt.Errorf("Questions %s: %w", m.ContentVersion, errs[0])
	}
	return m, nil
}

// LabVersion reads the version of this lab.
func LabVersion(path string) (string, error) {
	data, err := os.ReadFile(path)
	if err != nil {
		return "", fmt.Errorf("Could not read the lab version (%s).", path)
	}
	return strings.TrimSpace(string(data)), nil
}
