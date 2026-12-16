is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

absent() { local out; out=$(kubectl -n k-crm get "$1" -o name) && ! grep -q "/crm-legacy" <<<"$out"; }
check "The legacy Deployment is gone" absent deployment
check "The legacy Service is gone" absent service
check "The generated legacy ConfigMap is gone" absent configmap
safe() { absent deployment && kubectl -n k-crm get deployment/crm service/crm && on "$CONTROLPLANE" 'test -s /course/k27/legacy/kustomization.yaml'; }
check "The other application and the files are untouched" safe
