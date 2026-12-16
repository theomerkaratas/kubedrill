is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

key() {
  local cm
  cm=$(kubectl -n k-settings get deployment notify -o jsonpath='{.spec.template.spec.containers[0].envFrom[0].configMapRef.name}') &&
  is k-settings "configmap/$cm" "{.data.$1}" "$2"
}
check "The Deployment gets LOG_LEVEL=warn" key LOG_LEVEL warn
check "The Deployment gets REGION=eu-central" key REGION eu-central
timeout_kept() { key LOG_LEVEL warn && key TIMEOUT 30; }
check "The Deployment still gets TIMEOUT=30" timeout_kept
notrepeated() { key LOG_LEVEL warn && on "$CONTROLPLANE" '! grep -q TIMEOUT /course/k14/overlays/prod/kustomization.yaml && grep -q "LOG_LEVEL=info" /course/k14/base/kustomization.yaml'; }
check "TIMEOUT is not repeated in the overlay, the base is unchanged" notrepeated
