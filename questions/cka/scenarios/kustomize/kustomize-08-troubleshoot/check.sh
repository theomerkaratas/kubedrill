is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "The overlay renders" kubectl kustomize /course/k8/overlays/qa
check "Deployment qa-search-api exists in k-qa" kubectl -n k-qa get deployment qa-search-api
check "It uses nginx:1.27-alpine" is k-qa deployment/qa-search-api '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
