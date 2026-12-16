is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

c='{.spec.template.spec.containers'
check "nginx uses tag 1.27-alpine" is k-inventory deployment/inventory-api "$c[0].image}" nginx:1.27-alpine
check "busybox uses tag 1.36" is k-inventory deployment/inventory-api "$c[1].image}" busybox:1.36
base() { is k-inventory deployment/inventory-api "$c[0].image}" nginx:1.27-alpine && on "$CONTROLPLANE" 'f=/course/k26/base/deployment.yaml; grep -q "nginx:1.25-alpine" $f && grep -q "busybox:1.35" $f && ! grep -q "^patch" /course/k26/overlays/prod/kustomization.yaml'; }
check "It was done with the images field, the base is unchanged" base
