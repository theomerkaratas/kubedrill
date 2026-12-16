has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "all.yaml contains the custom value" on "$CONTROLPLANE" 'grep -q "^timezone: Europe/Istanbul" /course/38/all.yaml'
check "all.yaml contains the chart defaults" on "$CONTROLPLANE" 'grep -q "^logFormat: json" /course/38/all.yaml && grep -q "^replicaCount: 1" /course/38/all.yaml'
check "user.json contains exactly the custom values" on "$CONTROLPLANE" '[ "$(tr -d "[:space:]" < /course/38/user.json)" = "{\"timezone\":\"Europe/Istanbul\"}" ]'
