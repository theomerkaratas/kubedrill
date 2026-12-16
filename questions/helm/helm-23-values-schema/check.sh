has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "Release quota-api is deployed in Namespace team-crux" is_deployed team-crux quota-api
check "It runs 2 replicas" value_is team-crux quota-api '{.spec.replicas}' 2
check "environment is prod" uses_value team-crux quota-api '"environment":"prod"'
schema() { is_deployed team-crux quota-api && on "$CONTROLPLANE" 'grep -q "\"minimum\": 1" /course/23/quota-api/values.schema.json && grep -q "\"staging\"" /course/23/quota-api/values.schema.json'; }
check "The schema of the chart was not modified" schema
