is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "The overlay deploys into k-invoices" on "$CONTROLPLANE" 'grep -Eq "^namespace: *\"?k-invoices" /course/k28/overlays/prod/kustomization.yaml'
check "Deployment invoice-api runs in k-invoices" kubectl -n k-invoices get deployment invoice-api
check "Service invoice-api exists in k-invoices" kubectl -n k-invoices get service invoice-api
clean() { local out; out=$(kubectl -n default get deployment,service -o name) && ! grep -q "/invoice-api$" <<<"$out"; }
check "Nothing is left behind in default" clean
