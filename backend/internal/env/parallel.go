package env

import (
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
func ParallelSafe(script string) bool {
	var commands, bodies []string
	end := ""
	for _, line := range textutil.SplitLines(strings.ReplaceAll(script, "\\\n", " ")) {
		if end != "" {
			if strings.TrimSpace(line) == end {
				end = ""
			} else {
				bodies = append(bodies, line)
			}
			continue
		}
		line = strings.TrimSpace(line)
		if line == "" || strings.HasPrefix(line, "#") {
			continue
		}
		commands = append(commands, line)
		if m := heredoc.FindStringSubmatch(line); m != nil {
			end = m[1] + m[2] + m[3]
		}
	}
	if len(commands) == 0 || end != "" {
		return false
	}
	for _, command := range commands {
		plain := strings.TrimSuffix(command, " 2>/dev/null || true")
		if !safeCommand.MatchString(plain) || unsafeAnywhere.MatchString(plain) || strings.Contains(plain, "|") {
			return false
		}
	}
	return !unsafeManifest.MatchString(strings.Join(bodies, "\n"))
}
