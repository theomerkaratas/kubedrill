package env

import (
	"fmt"
	"regexp"
	"strings"
)

// A setup that may run next to others (ParallelSafe) is not yet one whose leftovers can be found again.
// If the cluster is to outlive the scenario, what the setup made has to be removable by name: namespaces
// it made itself with fresh_ns, and files under /course. This is the stricter test for that. It only
// ever turns a safe answer into an unsafe one, so ParallelSafe, which batches exam setups, stays as it was.
var (
	// Objects that belong to no namespace, so deleting the namespaces would leave them behind.
	// Some other scenario, or the lab itself, may own an object of the same name.
	clusterScopedCommand = regexp.MustCompile(`(?i)\b(pvs?|persistentvolumes?|sc|storageclass(es)?|priorityclass(es)?|pc|` +
		`clusterroles?|clusterrolebindings?|ingressclass(es)?|gatewayclass(es)?|runtimeclass(es)?|csrs?|` +
		`certificatesigningrequests?|volumeattachments?|apiservices?)\b|\s-A\b|--all-namespaces`)
	clusterScopedKind = regexp.MustCompile(`(?m)^\s*kind:\s*"?(PersistentVolume|StorageClass|PriorityClass|IngressClass|GatewayClass|` +
		`RuntimeClass|Namespace|CertificateSigningRequest|VolumeAttachment|Cluster\w*)\b`)

	freshNamespace = regexp.MustCompile(`^fresh_ns\s+["']?([A-Za-z0-9._-]+)["']?\s*$`)
	// Where a command or a manifest names a namespace.
	namespaceFlag   = regexp.MustCompile(`(?:^|\s)(?:-n|--namespace)(?:\s+|=)["']?([^\s"']+)`)
	namespaceField  = regexp.MustCompile(`\bnamespace:\s*["']?([^\s"',}]+)`)
	namespaceObject = regexp.MustCompile(`\b(?:namespaces?|ns)\s+["']?([^\s"'-][^\s"']*)`)
	// kubectl <verb> namespace <name>: the command is about that namespace itself.
	namespaceTarget = regexp.MustCompile(`^kubectl\s+(?:-\S+\s+)*[a-z-]+\s+(?:namespaces?|ns)\s+["']?([^\s"'-][^\s"']*)`)
)

// What kubectl may do without naming a namespace: it changes nothing. rollout is only read-only for
// some of its subcommands (see changesNothing).
var readOnly = map[string]bool{"get": true, "describe": true, "wait": true, "logs": true, "explain": true,
	"version": true, "api-resources": true, "api-versions": true, "rollout": true}

// changesNothing says whether a kubectl command only reads. words are its words without flags.
func changesNothing(words []string) bool {
	if len(words) == 0 || !readOnly[words[0]] {
		return false
	}
	// rollout restart, undo, pause and resume change things; only status and history don't.
	return words[0] != "rollout" || len(words) > 1 && (words[1] == "status" || words[1] == "history")
}

// footprintVerdict is "" if everything the setup creates or changes is in namespaces it made itself (or
// is a file it writes), else what is not. Anything it can't tell counts against the script.
func footprintVerdict(script string) string {
	steps, _ := splitScript(script)
	own := map[string]bool{}
	for _, s := range steps {
		if m := freshNamespace.FindStringSubmatch(s.command); m != nil {
			own[m[1]] = true
		}
	}
	outside := func(name string) bool { return !own[name] }
	for _, s := range steps {
		command := s.command
		if strings.HasPrefix(command, "helm ") {
			// ParallelSafe lets "helm uninstall" through, but without a release's namespace and chart it can't
			// be told what it removes.
			return fmt.Sprintf("%q is a helm command, whose effects can't be told from the script", clip(command))
		}
		if !strings.HasPrefix(command, "kubectl ") {
			continue
		}
		if m := clusterScopedCommand.FindString(command); m != "" {
			return fmt.Sprintf("%q works on something that belongs to no namespace (%s)", clip(command), strings.TrimSpace(m))
		}
		words := kubectlWords(command)
		if len(words) == 0 || words[0] == "config" {
			return fmt.Sprintf("%q changes the kubeconfig or can't be read", clip(command))
		}
		// Every namespace the command mentions must be one the script made. Matching loosely here only
		// ever errs towards "not safe".
		mentioned := append(namespaceFlag.FindAllStringSubmatch(command, -1), namespaceObject.FindAllStringSubmatch(command, -1)...)
		for _, m := range mentioned {
			if outside(m[1]) {
				return fmt.Sprintf("%q uses the namespace %s, which it did not create", clip(command), m[1])
			}
		}
		// A command that changes something has to say where: with -n, on namespaces itself, or in a manifest
		// whose every object has a namespace. Otherwise the object lands in "default".
		says := namespaceFlag.MatchString(command)
		if targets, isNamespace := namespaceTargets(command, words); isNamespace {
			if len(targets) == 0 && !changesNothing(words) {
				return fmt.Sprintf("%q changes namespaces without naming them (--all, a selector or no name)", clip(command))
			}
			for _, name := range targets {
				if outside(name) {
					return fmt.Sprintf("%q is about the namespace %s, which it did not create", clip(command), name)
				}
			}
			says = says || len(targets) > 0
		} else if !says && strings.Contains(command, "<<") && !changesNothing(words) {
			if reason := documentsOutside(s.body, outside); reason != "" {
				return fmt.Sprintf("%q: %s", clip(command), reason)
			}
			says = true
		}
		if !says && !changesNothing(words) {
			return fmt.Sprintf("%q does not say which namespace it is for", clip(command))
		}
	}
	for _, s := range steps {
		if m := clusterScopedKind.FindStringSubmatch(s.body); m != nil {
			return fmt.Sprintf("a manifest or file it writes has an object that belongs to no namespace (%s)", m[1])
		}
		for _, m := range namespaceField.FindAllStringSubmatch(s.body, -1) {
			if outside(m[1]) {
				return fmt.Sprintf("a manifest or file it writes uses the namespace %s, which it did not create", m[1])
			}
		}
	}
	return ""
}

// kubectlWords are the words of a kubectl command that are not flags or flags' values: the verb, then
// what it is about. Flags that take a value as a separate word are skipped with it; others written as
// "--flag value" leave the value among the words, which errs towards "not safe".
func kubectlWords(command string) []string {
	fields := strings.Fields(command)
	var words []string
	for i := 1; i < len(fields); i++ {
		switch f := fields[i]; {
		case f == "-n" || f == "--namespace" || f == "--context" || f == "--kubeconfig" || f == "-s":
			i++
		case strings.HasPrefix(f, "-"):
		default:
			words = append(words, f)
		}
	}
	return words
}

// namespaceTargets says whether the command is about namespaces themselves (kubectl delete ns a b,
// delete ns/a, label namespace a k=v) and, if so, names every one of them. A selector or --all names
// none, so the list stays empty for them.
func namespaceTargets(command string, words []string) (names []string, isNamespace bool) {
	if len(words) < 2 {
		return nil, false
	}
	resource, name, slash := strings.Cut(words[1], "/")
	kinds := strings.Split(resource, ",")
	hit := false
	for _, k := range kinds {
		if k == "ns" || k == "namespace" || k == "namespaces" {
			hit = true
		}
	}
	if !hit {
		return nil, false
	}
	if len(kinds) > 1 { // "ns,pods": which of the names is for which kind?
		return nil, true
	}
	if slash {
		names = append(names, name)
	}
	for _, w := range words[2:] {
		if (words[0] == "label" || words[0] == "annotate") && (strings.Contains(w, "=") || strings.HasSuffix(w, "-")) {
			continue // key=value and key- are not names
		}
		names = append(names, strings.Split(w, ",")...)
	}
	for _, f := range strings.Fields(command) {
		if f == "-A" || strings.HasPrefix(f, "--all") || strings.HasPrefix(f, "-l") || strings.HasPrefix(f, "--selector") {
			return nil, true
		}
	}
	return names, true
}

// documentsOutside is "" if every object of a manifest says, in its own metadata, that it lives in a
// namespace the script made. Else it says which one doesn't. It reads the text, not the YAML, so
// anything laid out unusually (a list, a flow mapping over several lines) counts as "not said".
func documentsOutside(body string, outside func(string) bool) string {
	var docs [][]string
	var cur []string
	for _, line := range strings.Split(body, "\n") {
		if strings.TrimRight(line, " \t") == "---" {
			docs, cur = append(docs, cur), nil
			continue
		}
		cur = append(cur, line)
	}
	docs = append(docs, cur)
	seen := 0
	for _, doc := range docs {
		content := false
		for _, line := range doc {
			if t := strings.TrimSpace(line); t != "" && !strings.HasPrefix(t, "#") {
				content = true
			}
		}
		if !content {
			continue
		}
		seen++
		for _, line := range doc {
			if listKind.MatchString(line) {
				return "it creates a list of objects, whose namespaces are not read one by one"
			}
		}
		ns, ok := metadataNamespace(doc)
		if !ok {
			return "an object in its manifest has no namespace of its own"
		}
		if outside(ns) {
			return fmt.Sprintf("an object in its manifest is in the namespace %s, which it did not create", ns)
		}
	}
	if seen == 0 {
		return "its manifest has no object"
	}
	return ""
}

var (
	listKind      = regexp.MustCompile(`^kind:\s*"?\w*List\b`)
	topMetadata   = regexp.MustCompile(`^metadata:\s*(.*)$`)
	flowNamespace = regexp.MustCompile(`\bnamespace:\s*["']?([^\s"',}]+)`)
	childKey      = regexp.MustCompile(`^(\s+)namespace:\s*["']?([^\s"'#]+)["']?\s*(#.*)?$`)
)

// metadataNamespace is the namespace in the metadata of the object, which has to start at column 0.
func metadataNamespace(doc []string) (string, bool) {
	for i, line := range doc {
		m := topMetadata.FindStringSubmatch(line)
		if m == nil {
			continue
		}
		if rest := strings.TrimSpace(m[1]); strings.HasPrefix(rest, "{") {
			if n := flowNamespace.FindStringSubmatch(rest); n != nil {
				return n[1], true
			}
			return "", false
		}
		indent := ""
		for _, child := range doc[i+1:] {
			if strings.TrimSpace(child) == "" || strings.HasPrefix(strings.TrimSpace(child), "#") {
				continue
			}
			if child[0] != ' ' && child[0] != '\t' { // the next top-level key
				break
			}
			if indent == "" {
				indent = child[:len(child)-len(strings.TrimLeft(child, " \t"))]
			}
			if n := childKey.FindStringSubmatch(child); n != nil && n[1] == indent {
				return n[2], true
			}
		}
		return "", false
	}
	return "", false
}
