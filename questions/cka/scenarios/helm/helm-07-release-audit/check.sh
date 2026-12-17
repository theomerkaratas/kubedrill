has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

v=/course/7/values.yaml
check "values.yaml contains the current user-supplied values" on "$CONTROLPLANE" "grep -q '^logLevel: error' $v && grep -q 'message: Billing EU' $v"
check "values.yaml contains no chart defaults" on "$CONTROLPLANE" "test -s $v && ! grep -Eq '^(replicaCount|image|service):' $v"
check "manifest.yaml contains the manifests of the current revision" on "$CONTROLPLANE" "grep -q '^kind: Deployment' /course/7/manifest.yaml && grep -q 'podinfo-6.7.1' /course/7/manifest.yaml"
check "first-version.txt contains the chart version of revision 1" on "$CONTROLPLANE" '[ "$(tr -d "[:space:]" < /course/7/first-version.txt)" = 6.7.0 ]'
