is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "The container has TZ=Europe/Istanbul" is k-billing-web deployment/billing-web '{.spec.template.spec.containers[0].env[?(@.name=="TZ")].value}' Europe/Istanbul
check "The overlay uses a JSON patch" on "$CONTROLPLANE" 'grep -q "op: add" /course/k37/overlays/prod/kustomization.yaml'
base() { is k-billing-web deployment/billing-web '{.spec.template.spec.containers[0].env[0].name}' TZ && on "$CONTROLPLANE" '! grep -q "env:" /course/k37/base/deployment.yaml'; }
check "The base was not modified" base
