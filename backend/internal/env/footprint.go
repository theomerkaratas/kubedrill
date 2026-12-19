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

// What kubectl may do without naming a namespace: it changes nothing.
var readOnly = map[string]bool{"get": true, "describe": true, "wait": true, "logs": true, "explain": true,
	"version": true, "api-resources": true, "api-versions": true, "rollout": true}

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
		if !strings.HasPrefix(s.command, "kubectl ") {
			continue
		}
		command := s.command
		if m := clusterScopedCommand.FindString(command); m != "" {
			return fmt.Sprintf("%q works on something that belongs to no namespace (%s)", clip(command), strings.TrimSpace(m))
		}
		verb, ok := kubectlVerb(command)
		if !ok || verb == "config" {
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
		// A command that changes something has to say where: with -n, on a namespace itself, or in a manifest
		// that has a namespace. Otherwise the object lands in "default".
		says := namespaceFlag.MatchString(command) || namespaceTarget.MatchString(command) ||
			(strings.Contains(command, "<<") && namespaceField.MatchString(s.body))
		if !says && !readOnly[verb] {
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

// kubectlVerb is the first word of a kubectl command that is not a flag or a flag's value.
func kubectlVerb(command string) (string, bool) {
	fields := strings.Fields(command)
	for i := 1; i < len(fields); i++ {
		switch f := fields[i]; {
		case f == "-n" || f == "--namespace" || f == "--context" || f == "--kubeconfig" || f == "-s":
			i++
		case strings.HasPrefix(f, "-"):
		default:
			return f, true
		}
	}
	return "", false
}
