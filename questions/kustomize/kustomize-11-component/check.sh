is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "debug is a Kustomize Component" on "$CONTROLPLANE" 'grep -q "^kind: Component" /course/k11/components/debug/kustomization.yaml'
check "The dev overlay uses the Component" on "$CONTROLPLANE" 'grep -q "^components:" /course/k11/overlays/dev/kustomization.yaml'
check "dev runs with LOG_LEVEL=debug" is k-portal-dev deployment/portal-api '{.spec.template.spec.containers[0].env[?(@.name=="LOG_LEVEL")].value}' debug
clean() { kubectl -n k-portal-prod get deployment portal-api && is k-portal-prod deployment/portal-api '{.spec.template.spec.containers[0].env}' ''; }
check "prod is deployed without the variable" clean
