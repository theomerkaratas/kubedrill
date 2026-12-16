is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "kustomization.yaml exists in /course/k1" on "$CONTROLPLANE" 'test -f /course/k1/kustomization.yaml'
check "It renders" kubectl kustomize /course/k1
check "Deployment portal exists in k-alpha" kubectl -n k-alpha get deployment portal
check "Service portal exists in k-alpha" kubectl -n k-alpha get service portal
check "The manifests were not edited" on "$CONTROLPLANE" 'test -f /course/k1/kustomization.yaml && ! grep -q namespace: /course/k1/deployment.yaml /course/k1/service.yaml'
