is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

p='{.spec.template.spec.containers[0].readinessProbe'
check "The probe does an HTTP GET on /" is k-catalog deployment/catalog-api "$p.httpGet.path}" /
check "The probe uses port 80" is k-catalog deployment/catalog-api "$p.httpGet.port}" 80
check "The probe runs every 5 seconds" is k-catalog deployment/catalog-api "$p.periodSeconds}" 5
base() { is k-catalog deployment/catalog-api "$p.periodSeconds}" 5 && on "$CONTROLPLANE" '! grep -q readinessProbe /course/k23/base/deployment.yaml'; }
check "The base was not modified" base
