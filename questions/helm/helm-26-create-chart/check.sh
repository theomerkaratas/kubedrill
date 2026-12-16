has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "Chart /course/26/greeter passes helm lint" helm lint /course/26/greeter
check "The chart defaults to 2 replicas" on "$CONTROLPLANE" 'helm show values /course/26/greeter | grep -Eq "^replicaCount: *2"'
check "Release greeter is deployed in Namespace team-echo" is_deployed team-echo greeter
check "The Deployment uses image nginx:1.27-alpine" value_is team-echo greeter '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
check "The Deployment has 2 replicas" value_is team-echo greeter '{.spec.replicas}' 2
