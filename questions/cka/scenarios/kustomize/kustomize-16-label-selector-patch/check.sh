is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "Deployment cart has 2 replicas" is k-store deployment/cart '{.spec.replicas}' 2
check "Deployment pricing has 2 replicas" is k-store deployment/pricing '{.spec.replicas}' 2
front() { is k-store deployment/cart '{.spec.replicas}' 2 && is k-store deployment/web '{.spec.replicas}' 1; }
check "Deployment web still has 1 replica" front
check "The patch selects by label" on "$CONTROLPLANE" 'grep -Eq "labelSelector: *.?tier *=+ *backend" /course/k16/overlays/prod/kustomization.yaml'
