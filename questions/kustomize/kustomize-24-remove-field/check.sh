is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "The Deployment has no nodeSelector" is k-sandbox deployment/render '{.spec.template.spec.nodeSelector}' ''
check "The Pod is running" kubectl -n k-sandbox rollout status deployment/render --timeout=60s
patch() { on "$CONTROLPLANE" 'grep -q "op: remove" /course/k24/overlays/sandbox/kustomization.yaml || grep -rq "op: remove" /course/k24/overlays/sandbox'; }
check "The overlay uses a JSON patch" patch
check "The base was not modified" on "$CONTROLPLANE" 'grep -rq "op: remove" /course/k24/overlays/sandbox && grep -q "disk: nvme" /course/k24/base/deployment.yaml'
