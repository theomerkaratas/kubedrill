kubectl delete namespace team-phoenix --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/31 && mkdir -p /course/31'
helm repo remove acme 2>/dev/null || true
