is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

c='{.spec.template.spec.containers[?(@.name=="log-agent")]'
check "Container log-agent uses image busybox:1.36" is k-audit deployment/audit-app "$c.image}" busybox:1.36
check "Container log-agent runs sleep 1d" is k-audit deployment/audit-app "$c.command}" '["sleep","1d"]'
kept() { is k-audit deployment/audit-app "$c.name}" log-agent && is k-audit deployment/audit-app '{.spec.template.spec.containers[?(@.name=="nginx")].image}' nginx:1.25-alpine; }
check "Container nginx is unchanged" kept
running() { is k-audit deployment/audit-app "$c.name}" log-agent && kubectl -n k-audit rollout status deployment/audit-app --timeout=60s; }
check "The Pod is running with both containers" running
