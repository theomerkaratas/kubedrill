is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "Memory request is 64Mi" is k-staging deployment/search '{.spec.template.spec.containers[0].resources.requests.memory}' 64Mi
check "Memory limit is 128Mi" is k-staging deployment/search '{.spec.template.spec.containers[0].resources.limits.memory}' 128Mi
rendered() { kubectl kustomize /course/k3/overlays/staging | grep -q 'memory: 128Mi'; }
check "The change is part of the staging overlay" rendered
check "The base was not modified" on "$CONTROLPLANE" 'grep -q 128Mi -r /course/k3/overlays && ! grep -q memory /course/k3/base/deployment.yaml'
