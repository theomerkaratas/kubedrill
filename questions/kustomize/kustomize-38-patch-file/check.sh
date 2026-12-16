is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "minReadySeconds is 10" is k-feed deployment/feed-web '{.spec.minReadySeconds}' 10
check "revisionHistoryLimit is 3" is k-feed deployment/feed-web '{.spec.revisionHistoryLimit}' 3
file() { on "$CONTROLPLANE" 'd=/course/k38/overlays/prod; grep -q "path:" $d/kustomization.yaml && grep -lq minReadySeconds $d/*.yaml && ! grep -q minReadySeconds $d/kustomization.yaml'; }
check "The patch is in its own file" file
base() { is k-feed deployment/feed-web '{.spec.minReadySeconds}' 10 && on "$CONTROLPLANE" '! grep -q minReadySeconds /course/k38/base/deployment.yaml'; }
check "The base was not modified" base
