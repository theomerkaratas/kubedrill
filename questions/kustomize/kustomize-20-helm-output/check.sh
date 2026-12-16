is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

f=/course/k20/base/podinfo.yaml
check "podinfo.yaml was rendered from chart version 6.7.1" on "$CONTROLPLANE" "grep -q 'helm.sh/chart: podinfo-6.7.1' $f"
check "podinfo.yaml contains no test Pods" on "$CONTROLPLANE" "test -s $f && ! grep -q 'helm.sh/hook' $f"
check "Deployment vendor-podinfo runs in k-vendor with 2 replicas" is k-vendor deployment/vendor-podinfo '{.spec.replicas}' 2
check "The label owner=platform is set" is k-vendor deployment/vendor-podinfo '{.metadata.labels.owner}' platform
norelease() { kubectl -n k-vendor get deployment vendor-podinfo && [ -z "$(helm list -A -a -q --filter '^vendor$')" ]; }
check "There is no Helm Release" norelease
