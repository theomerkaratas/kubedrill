package env

import (
	"context"
	"encoding/json"
	"fmt"
	"os"
	"regexp"
	"strconv"
	"strings"
	"time"
)

// What the lab keeps in the nested Docker (the dind-data volume): the kind node image (about 1 GB, and
// a download if it is lost), the nodes and their data, and whatever scenarios pulled or ran next to them.
// Cleanup removes only what nothing uses: it never forces anything, so Docker itself refuses to remove
// an image that a container (running or stopped) still has.

// kindLabel is on every container of the lab cluster: the nodes, and the machines kubeadm questions add.
const kindLabel = "io.x-k8s.kind.cluster"

var sizeText = regexp.MustCompile(`^\s*([\d.]+)\s*([kKMGTP]?B)`)

// dfUnits are the decimal units `docker system df` writes ("1.31GB").
var dfUnits = map[string]float64{"B": 1, "kB": 1e3, "KB": 1e3, "MB": 1e6, "GB": 1e9, "TB": 1e12, "PB": 1e15}

// parseSize reads "1.31GB" or "0B (0%)", in bytes.
func parseSize(s string) int64 {
	m := sizeText.FindStringSubmatch(s)
	if m == nil {
		return 0
	}
	n, err := strconv.ParseFloat(m[1], 64)
	if err != nil {
		return 0
	}
	return int64(n * dfUnits[m[2]])
}

// Disk is the body of GET /api/env/disk, in bytes.
type Disk struct {
	Images     int64 `json:"images"`
	Containers int64 `json:"containers"`
	Volumes    int64 `json:"volumes"`
	BuildCache int64 `json:"buildCache"`
	Total      int64 `json:"total"`
	// What a cleanup would remove now.
	UnusedImages      int `json:"unusedImages"`
	StoppedContainers int `json:"stoppedContainers"`
}

// summarizeDf reads `docker system df --format '{{json .}}'`, one row per kind of thing. nil: no rows.
func summarizeDf(out string) *Disk {
	var d Disk
	rows := 0
	for _, line := range strings.Split(out, "\n") {
		var row struct{ Type, Size string }
		if json.Unmarshal([]byte(line), &row) != nil || row.Type == "" {
			continue
		}
		size := parseSize(row.Size)
		switch row.Type {
		case "Images":
			d.Images = size
		case "Containers":
			d.Containers = size
		case "Local Volumes":
			d.Volumes = size
		case "Build Cache":
			d.BuildCache = size
		default:
			continue
		}
		rows++
	}
	if rows == 0 {
		return nil
	}
	d.Total = d.Images + d.Containers + d.Volumes + d.BuildCache
	return &d
}

type unusedImage struct{ id, ref string }

// removable is what cleanup would remove: the ids of stopped containers which are not lab nodes, and
// the images that are not the node image. Images which are in use stay: rmi refuses them.
func (e *Env) removable(ctx context.Context) (containers []string, images []unusedImage, err error) {
	code, out := e.run(ctx, 30*time.Second, nil, "docker", "ps", "-a",
		"--filter", "status=exited", "--filter", "status=created", "--filter", "status=dead",
		"--format", `{{.ID}}|{{.Label "`+kindLabel+`"}}`)
	if code != 0 {
		return nil, nil, tail(out, 500)
	}
	for _, line := range strings.Split(out, "\n") {
		id, label, _ := strings.Cut(strings.TrimSpace(line), "|")
		if id != "" && label == "" { // a node, even a stopped one, is the cluster
			containers = append(containers, id)
		}
	}

	code, out = e.run(ctx, 30*time.Second, nil, "docker", "image", "ls", "-a", "--format", "{{.ID}}|{{.Repository}}:{{.Tag}}")
	if code != 0 {
		return nil, nil, tail(out, 500)
	}
	type row struct{ id, ref string }
	var rows []row
	keep := map[string]bool{} // image ids: the node image, under any of its names
	for _, line := range strings.Split(out, "\n") {
		id, ref, ok := strings.Cut(strings.TrimSpace(line), "|")
		if !ok || id == "" {
			continue
		}
		rows = append(rows, row{id, ref})
		if ref == e.cfg.NodeImage {
			keep[id] = true
		}
	}
	for _, r := range rows {
		if keep[r.id] {
			continue
		}
		ref := r.ref
		if strings.HasSuffix(ref, ":<none>") {
			ref = r.id
		}
		images = append(images, unusedImage{r.id, ref})
	}
	return containers, images, nil
}

// Disk reports the size of the nested Docker and what a cleanup could remove. nil: Docker did not answer.
func (e *Env) Disk(ctx context.Context) *Disk {
	code, out := e.run(ctx, 60*time.Second, nil, "docker", "system", "df", "--format", "{{json .}}")
	if code != 0 {
		return nil
	}
	d := summarizeDf(out)
	if d == nil {
		return nil
	}
	if containers, images, err := e.removable(ctx); err == nil {
		d.StoppedContainers = len(containers)
		d.UnusedImages = len(images)
	}
	return d
}

// CleanupResult is the body of POST /api/env/cleanup.
type CleanupResult struct {
	OK                bool   `json:"ok"`
	RemovedContainers int    `json:"removedContainers"`
	RemovedImages     int    `json:"removedImages"`
	Freed             int64  `json:"freed"`
	Output            string `json:"output,omitempty"`
}

// Cleanup removes the stopped containers which are not nodes, then the unused images except the node image.
// busy: a setup, reset or check is in progress, and nothing was touched.
func (e *Env) Cleanup(ctx context.Context) (res CleanupResult, busy bool, err error) {
	if !e.Life.TryLock() {
		return res, true, nil
	}
	defer e.Life.Unlock()
	release := e.Life.CheckGuard()
	if release == nil {
		return res, true, nil // an answer is being checked
	}
	defer release()

	before := e.Disk(ctx)
	containers, images, err := e.removable(ctx)
	if err != nil {
		return res, false, err
	}
	var problems []string
	if len(containers) > 0 {
		if code, out := e.run(ctx, 120*time.Second, nil, "docker", append([]string{"rm", "-v"}, containers...)...); code != 0 {
			problems = append(problems, out)
		}
	}
	if len(images) > 0 {
		refs := make([]string, len(images))
		for i, img := range images {
			refs[i] = img.ref
		}
		// No -f: an image that a container still uses is refused, and the others go on.
		if code, out := e.run(ctx, 300*time.Second, nil, "docker", append([]string{"rmi"}, refs...)...); code != 0 {
			problems = append(problems, out)
		}
	}
	// Whatever is left dangling after that.
	e.run(ctx, 120*time.Second, nil, "docker", "image", "prune", "-f")

	res.OK = true
	if c, i, err := e.removable(ctx); err == nil {
		res.RemovedContainers, res.RemovedImages = len(containers)-len(c), len(images)-len(i)
	}
	if after := e.Disk(ctx); before != nil && after != nil && before.Total > after.Total {
		res.Freed = before.Total - after.Total
	}
	if len(problems) > 0 {
		// Normal: images still in use are refused. Kept for the log, not shown as a failure.
		fmt.Fprintf(os.Stderr, "cleanup: some things stayed:\n%s\n", strings.Join(problems, "\n"))
	}
	return res, false, nil
}
