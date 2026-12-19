package textutil

import (
	"reflect"
	"testing"
)

func TestSplitLinesMatchesPython(t *testing.T) {
	for in, want := range map[string][]string{
		"":                nil,
		"a":               {"a"},
		"a\n":             {"a"},
		"a\n\nb":          {"a", "", "b"},
		"a\r\nb":          {"a", "b"},
		"a\rb":            {"a", "b"},
		"a\u2028b\u0085c": {"a", "b", "c"},
		"\\\n":            {"\\"},
	} {
		if got := SplitLines(in); !reflect.DeepEqual(got, want) {
			t.Errorf("%q: got %q, want %q", in, got, want)
		}
	}
}

func TestHeadTail(t *testing.T) {
	if Head("héllo", 2) != "hé" || Tail("héllo", 2) != "lo" || Head("ab", 5) != "ab" || Tail("ab", 5) != "ab" {
		t.Fatal("wrong cut")
	}
}
