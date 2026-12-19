package env

import (
	"encoding/json"
	"fmt"
	"regexp"
	"strconv"
	"strings"
)

// CPU and memory of the lab's own containers, from `docker stats --no-stream` of the nested Docker.
var (
	memoryUsed = regexp.MustCompile(`^\s*([\d.]+)\s*([KMGT]?i?B)`)
	units      = map[string]float64{"B": 1, "KiB": 1 << 10, "MiB": 1 << 20, "GiB": 1 << 30, "TiB": 1 << 40}
)

// memoryBytes is the "used" half of "657.5MiB / 7.75GiB", in bytes.
func memoryBytes(usage string) (int64, error) {
	m := memoryUsed.FindStringSubmatch(usage)
	if m == nil {
		return 0, nil
	}
	n, err := strconv.ParseFloat(m[1], 64)
	if err != nil {
		return 0, err
	}
	unit, ok := units[m[2]]
	if !ok {
		unit = 1
	}
	return int64(n * unit), nil
}

// Usage is the body of GET /api/env/usage.
type Usage struct {
	CPU    float64 `json:"cpu"`
	Memory int64   `json:"memory"`
}

func text(v any) (string, bool) {
	switch v := v.(type) {
	case string:
		return v, true
	case float64:
		return strconv.FormatFloat(v, 'f', -1, 64), true
	}
	return "", false
}

// Summarize sums the containers (one JSON object per line), or returns nil if none is running.
func Summarize(stats string) *Usage {
	var cpu float64
	var memory int64
	seen := 0
	for _, line := range strings.Split(stats, "\n") {
		var row map[string]any
		if json.Unmarshal([]byte(line), &row) != nil {
			continue
		}
		perc, ok1 := text(row["CPUPerc"])
		usage, ok2 := text(row["MemUsage"])
		if !ok1 || !ok2 {
			continue
		}
		perc = strings.TrimRight(perc, "%")
		c := 0.0
		if perc != "" {
			var err error
			if c, err = strconv.ParseFloat(perc, 64); err != nil {
				continue
			}
		}
		m, err := memoryBytes(usage)
		if err != nil {
			continue
		}
		cpu += c
		memory += m
		seen++
	}
	if seen == 0 {
		return nil
	}
	// Rounded to one decimal like Python's round(), which looks at the exact binary value.
	rounded, _ := strconv.ParseFloat(fmt.Sprintf("%.1f", cpu/100), 64)
	return &Usage{CPU: rounded, Memory: memory}
}
