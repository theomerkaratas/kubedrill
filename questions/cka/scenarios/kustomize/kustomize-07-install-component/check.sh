is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "Deployment status-page runs in k-monitoring" kubectl -n k-monitoring get deployment status-page
check "Service status-page exists in k-monitoring" kubectl -n k-monitoring get service status-page
check "final.yaml contains the rendered Deployment for k-monitoring" on "$CONTROLPLANE" 'grep -q "kind: Deployment" /course/k7/final.yaml && grep -q "namespace: k-monitoring" /course/k7/final.yaml'
clean() { kubectl get namespace k-monitoring && ! kubectl -n default get deployment status-page; }
check "Nothing was installed into default" clean
