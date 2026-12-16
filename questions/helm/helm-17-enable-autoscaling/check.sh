has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "defaults.yaml contains the default values of the chart" on "$CONTROLPLANE" 'grep -q "^hpa:" /course/17/defaults.yaml && grep -q "^replicaCount:" /course/17/defaults.yaml'
hpa() { [ "$(kubectl -n team-cetus get hpa -o jsonpath="{.items[0]$1}" 2>/dev/null)" = "$2" ]; }
check "An HPA with maxReplicas 5 exists" hpa .spec.maxReplicas 5
check "The HPA targets 75% CPU" hpa '.spec.metrics[0].resource.target.averageUtilization' 75
owned() { uses_value team-cetus cetus-api '"hpa":' && has_chart team-cetus cetus-api podinfo-6.7.0; }
check "The HPA is configured through the Release, still on chart 6.7.0" owned
kept() { uses_value team-cetus cetus-api '"hpa":' && uses_value team-cetus cetus-api '"message":"Cetus"' && uses_value team-cetus cetus-api '"logLevel":"warn"'; }
check "The existing custom values were kept" kept
