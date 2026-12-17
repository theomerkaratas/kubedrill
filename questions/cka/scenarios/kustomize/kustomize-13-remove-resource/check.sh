is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

rendered() { on "$CONTROLPLANE" 'out=$(KUBECONFIG=/etc/kubernetes/admin.conf kubectl kustomize /course/k13/overlays/prod) && grep -q "name: billing-ui" <<<"$out" && ! grep -q "name: debug-console" <<<"$out"'; }
check "The prod overlay no longer renders debug-console" rendered
gone() { local out; out=$(kubectl -n k-live get service -o name) && grep -qx service/billing-ui <<<"$out" && ! grep -qx service/debug-console <<<"$out"; }
check "The Service is gone from k-live, Service billing-ui is still there" gone
base() { rendered && on "$CONTROLPLANE" 'grep -q debug-service.yaml /course/k13/base/kustomization.yaml'; }
check "It was removed in the overlay, the base is unchanged" base
