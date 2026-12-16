has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "The chart passes helm lint" helm lint /course/9/inventory
check "Release inventory is deployed in Namespace warehouse" is_deployed warehouse inventory
check "The Deployment uses image nginx:1.27-alpine" value_is warehouse inventory '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
check "The Deployment has 2 replicas" value_is warehouse inventory '{.spec.replicas}' 2
