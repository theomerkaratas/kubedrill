"""Decides which question setups may run at the same time.

A setup qualifies only if everything it does is recognised as creating things of its own:
a namespace, objects in it, files under /course. Anything else (nodes, shared helpers,
loops, commands on a node) makes it run by itself, as every setup used to.
"""
import re

SAFE_COMMAND = re.compile(
    r"^(source /questions/_shared/exam\.sh$|fresh_ns |fresh_dir /course/|put /course/|kubectl |helm uninstall )")
# Cluster-wide things that another question could trip over, wherever they appear.
UNSAFE_ANYWHERE = re.compile(
    r"kube-system|is-default-class|globalDefault|\b(cordon|uncordon|drain|taint)\b|\bnodes?\b|kind: Node"
    r"|CustomResourceDefinition|\bcrds?\b|APIService|apiservice|WebhookConfiguration|AdmissionPolicy"
    r"|\$\(|`|&&|;", re.I)
HEREDOC = re.compile(r"<<-?\s*(['\"]?)(\w+)\1")


def parallel_safe(script):
    commands, bodies, end = [], [], None
    for line in script.replace("\\\n", " ").splitlines():
        if end:
            if line.strip() == end:
                end = None
            else:
                bodies.append(line)
            continue
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        commands.append(line)
        found = HEREDOC.search(line)
        if found:
            end = found[2]
    if not commands or end:
        return False
    for command in commands:
        plain = command.removesuffix(" 2>/dev/null || true")
        if not SAFE_COMMAND.match(plain) or UNSAFE_ANYWHERE.search(plain) or "|" in plain:
            return False
    # Heredoc bodies are manifests and files: only what they create matters.
    manifests = "\n".join(bodies)
    return not re.search(r"is-default-class|globalDefault: *true|kind: *(Node|CustomResourceDefinition|APIService|"
                         r"\w*WebhookConfiguration|\w*AdmissionPolicy\w*)|namespace: *kube-system", manifests)
