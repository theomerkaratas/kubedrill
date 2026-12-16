has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "The Deployment has 2 replicas" value_is team-kite feed-api '{.spec.replicas}' 2
clean() { is_deployed team-kite feed-api && [ "$(helm get values feed-api -n team-kite -o json)" = '{"replicaCount":2}' ]; }
check "replicaCount is the only custom value" clean
