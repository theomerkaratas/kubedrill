has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "Package /course/14/dist/notifier-1.4.0.tgz exists" on "$CONTROLPLANE" 'test -s /course/14/dist/notifier-1.4.0.tgz'
check "The package defaults to 2 replicas" on "$CONTROLPLANE" 'tar -xzOf /course/14/dist/notifier-1.4.0.tgz notifier/values.yaml | grep -Eq "^replicaCount: *2"'
check "Release notifier is deployed with chart 1.4.0" has_chart alerts notifier notifier-1.4.0
check "The Deployment has 2 replicas" value_is alerts notifier '{.spec.replicas}' 2
