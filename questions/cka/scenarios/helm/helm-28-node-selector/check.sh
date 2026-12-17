has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "The Pods require a node with disktype=ssd" value_is team-corvus index-api-podinfo '{.spec.template.spec.nodeSelector.disktype}' ssd
check "The container requests 96Mi of memory" value_is team-corvus index-api-podinfo '{.spec.template.spec.containers[0].resources.requests.memory}' 96Mi
kept() { uses_value team-corvus index-api '"disktype":"ssd"' && uses_value team-corvus index-api '"message":"Corvus index"' && has_chart team-corvus index-api podinfo-6.7.1; }
check "It was changed through Helm, keeping the chart version and custom values" kept
