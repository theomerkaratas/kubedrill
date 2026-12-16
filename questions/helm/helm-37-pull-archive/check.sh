has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "podinfo-6.7.0.tgz is in /course/37" on "$CONTROLPLANE" 'test -s /course/37/podinfo-6.7.0.tgz'
check "Release offline-web is deployed with chart 6.7.0" has_chart team-yak offline-web podinfo-6.7.0
check "It runs 2 replicas" value_is team-yak offline-web-podinfo '{.spec.replicas}' 2
