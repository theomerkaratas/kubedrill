package env

import (
	"fmt"
	"regexp"
	"strings"

	"github.com/theomerkaratas/kubedrill/backend/internal/textutil"
)

// Decides which question setups may run at the same time.
//
// A setup qualifies only if everything it does is recognised as creating things of its own:
// a namespace, objects in it, files under /course. Anything else (nodes, shared helpers,
// loops, commands on a node) makes it run by itself, as every setup used to.
var (
	safeCommand = regexp.MustCompile(
		`^(source /questions/_shared/exam\.sh$|fresh_ns |fresh_dir /course/|put /course/|kubectl |helm uninstall )`)
	// What the classifier accepts besides: learn.sh, which exam.sh sources and which only defines functions.
	// Kept out of safeCommand so that the batching of exam setups stays as it was.
	safeCommandOrLearn = regexp.MustCompile(`^(source /questions/_shared/learn\.sh$|` + safeCommand.String()[2:])
	// Cluster-wide things that another question could trip over, wherever they appear.
	unsafeAnywhere = regexp.MustCompile(`(?i)kube-system|is-default-class|globalDefault|\b(cordon|uncordon|drain|taint)\b|\bnodes?\b|kind: Node` +
		`|CustomResourceDefinition|\bcrds?\b|APIService|apiservice|WebhookConfiguration|AdmissionPolicy` +
		"|\\$\\(|`|&&|;")
	// Alternatives instead of a back-reference: <<'EOF', <<"EOF" or <<EOF.
	heredoc = regexp.MustCompile(`<<-?\s*(?:'(\w+)'|"(\w+)"|(\w+))`)
	// Heredoc bodies are manifests and files: only what they create matters.
	unsafeManifest = regexp.MustCompile(`is-default-class|globalDefault: *true|kind: *(Node|CustomResourceDefinition|APIService|` +
		`\w*WebhookConfiguration|\w*AdmissionPolicy\w*)|namespace: *kube-system`)
)

// ParallelSafe says whether the setup script may run next to others.
func ParallelSafe(script string) bool { return parallelVerdict(script, safeCommand) == "" }

// parallelVerdict is "" if the setup script may run next to others, else why it must run by itself.
// safe is what a command has to look like to be known as staying inside its own namespace.
func parallelVerdict(script string, safe *regexp.Regexp) string {
	steps, open := splitScript(script)
	if len(steps) == 0 {
		return "the setup script has no commands"
	}
	if open {
		return "a heredoc in the setup script is not closed"
	}
	var bodies []string
	for _, step := range steps {
		command := step.command
		plain := strings.TrimSuffix(command, " 2>/dev/null || true")
		if m := unsafeAnywhere.FindString(plain); m != "" {
			return fmt.Sprintf("%q touches something cluster-wide (%s)", clip(command), strings.TrimSpace(m))
		}
		if !safe.MatchString(plain) {
			return fmt.Sprintf("%q is not a command known to stay inside its own namespace", clip(command))
		}
		if strings.Contains(plain, "|") {
			return fmt.Sprintf("%q uses a pipe", clip(command))
		}
		bodies = append(bodies, step.body)
	}
	if m := unsafeManifest.FindString(strings.Join(bodies, "\n")); m != "" {
		return fmt.Sprintf("a manifest or file it writes has something cluster-wide (%s)", m)
	}
	return ""
}

// step is one command of a script and the heredoc body it reads, if any.
type step struct{ command, body string }

// splitScript returns the commands of a script (one per logical line, comments and blanks dropped).
// open: a heredoc is never closed.
func splitScript(script string) (steps []step, open bool) {
	end := ""
	var body []string
	flush := func() {
		if len(steps) > 0 && len(body) > 0 {
			steps[len(steps)-1].body = strings.Join(body, "\n")
		}
		body = nil
	}
	for _, line := range textutil.SplitLines(strings.ReplaceAll(script, "\\\n", " ")) {
		if end != "" {
			if strings.TrimSpace(line) == end {
				end = ""
				flush()
			} else {
				body = append(body, line)
			}
			continue
		}
		line = strings.TrimSpace(line)
		if line == "" || strings.HasPrefix(line, "#") {
			continue
		}
		steps = append(steps, step{command: line})
		if m := heredoc.FindStringSubmatch(line); m != nil {
			end = m[1] + m[2] + m[3]
		}
	}
	return steps, end != ""
}

func clip(s string) string { return textutil.Head(s, 80) }
