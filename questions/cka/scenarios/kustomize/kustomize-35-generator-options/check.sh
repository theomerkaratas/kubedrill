is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "ConfigMap feature-flags exists without a suffix" is k-flags configmap/feature-flags '{.data.DARK_MODE}' on
hashed() { local out; out=$(kubectl -n k-flags get configmap -o name) && grep -Eq '^configmap/ui-text-[a-z0-9]+$' <<<"$out" && ! grep -qx configmap/ui-text <<<"$out"; }
check "ConfigMap ui-text exists with a hash suffix" hashed
