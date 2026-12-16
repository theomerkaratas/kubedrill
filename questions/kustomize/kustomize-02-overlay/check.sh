is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "Deployment prod-shop exists in k-prod" kubectl -n k-prod get deployment prod-shop
check "Service prod-shop exists in k-prod" kubectl -n k-prod get service prod-shop
check "It has 3 replicas" is k-prod deployment/prod-shop '{.spec.replicas}' 3
check "It uses nginx:1.27-alpine" is k-prod deployment/prod-shop '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
check "The base was not modified" on "$CONTROLPLANE" 'test -f /course/k2/overlays/prod/kustomization.yaml && grep -q nginx:1.25-alpine /course/k2/base/deployment.yaml'
