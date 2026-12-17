has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "app-version.txt contains the application version" on "$CONTROLPLANE" '[ "$(tr -d "[:space:]\"" < /course/32/app-version.txt)" = 3.8.1 ]'
check "defaults.yaml contains the default values" on "$CONTROLPLANE" 'grep -q "^replicaCount:" /course/32/defaults.yaml && grep -q "^image:" /course/32/defaults.yaml'
check "Release mystery is deployed from the package" has_chart team-sphinx mystery mystery-0.9.4
