package env

import (
	"fmt"
	"testing"
)

func row(cpu, mem string) string {
	return fmt.Sprintf(`{"CPUPerc":%q,"MemUsage":"%s / 7.75GiB","ID":"x"}`, cpu, mem)
}

func TestSummarize(t *testing.T) {
	got := Summarize(row("12.5%", "657.5MiB") + "\n" + row("1.0%", "1.5GiB"))
	if got == nil || got.CPU != 0.1 || got.Memory != int64(657.5*(1<<20))+int64(1.5*(1<<30)) {
		t.Errorf("sums the containers: %+v", got)
	}
	if got := Summarize(row("250.0%", "10MiB")); got.CPU != 2.5 {
		t.Errorf("cores, not percent: %+v", got)
	}
	if Summarize("") != nil || Summarize("Error response from daemon: boom") != nil {
		t.Error("nothing running is nil")
	}
	if got := Summarize("warning\n" + row("100%", "1MiB")); got == nil || got.CPU != 1.0 {
		t.Errorf("odd lines are skipped: %+v", got)
	}
	if Summarize(`{"ID": "x"}`) != nil {
		t.Error("a row without numbers")
	}
	// Python's round() is exact: 0.35 is a hair below, 0.25 is a tie that goes to even.
	if Summarize(row("35%", "1MiB")).CPU != 0.3 || Summarize(row("25%", "1MiB")).CPU != 0.2 {
		t.Error("rounding")
	}
}

func TestMemoryBytes(t *testing.T) {
	for in, want := range map[string]int64{
		"657.5MiB / 7.75GiB": int64(657.5 * (1 << 20)), "1.5GiB / 7.75GiB": int64(1.5 * (1 << 30)), "": 0, "12B / 1GiB": 12,
	} {
		if got, _ := memoryBytes(in); got != want {
			t.Errorf("%q: %d, want %d", in, got, want)
		}
	}
}
