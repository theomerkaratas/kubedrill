is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "The Deployment has 4 replicas" is k-queue deployment/queue-web '{.spec.replicas}' 4
check "The overlay uses the replicas field" on "$CONTROLPLANE" 'f=/course/k31/overlays/prod/kustomization.yaml; grep -q "^replicas:" $f && ! grep -q "^patch" $f'
base() { is k-queue deployment/queue-web '{.spec.replicas}' 4 && on "$CONTROLPLANE" 'grep -q "replicas: 1" /course/k31/base/deployment.yaml'; }
check "The base was not modified" base
