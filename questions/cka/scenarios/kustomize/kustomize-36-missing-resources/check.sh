is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "Service orders-web exists" kubectl -n k-orders get service orders-web
check "ConfigMap orders-web-config exists" kubectl -n k-orders get configmap orders-web-config
listed() { on "$CONTROLPLANE" 'out=$(KUBECONFIG=/etc/kubernetes/admin.conf kubectl kustomize /course/k36) && grep -q "kind: Service" <<<"$out" && grep -q "kind: ConfigMap" <<<"$out" && grep -q "kind: Deployment" <<<"$out"'; }
check "All three manifests are part of the kustomization" listed
