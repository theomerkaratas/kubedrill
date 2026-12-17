has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "The Service sends traffic to port 80" uses_value team-hydra status-api '"targetPort":80'
passes() { uses_value team-hydra status-api '"targetPort":80' && helm test status-api -n team-hydra --timeout 60s; }
check "helm test passes" passes
