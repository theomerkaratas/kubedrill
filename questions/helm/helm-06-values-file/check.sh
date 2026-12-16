has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "Release storefront is deployed in Namespace shop with chart 6.7.1" has_chart shop storefront podinfo-6.7.1
check "The Deployment has 4 replicas" value_is shop storefront-podinfo '{.spec.replicas}' 4
check "ui.message from the values file is applied" uses_value shop storefront '"message":"Welcome to the storefront"'
check "logLevel from the values file is applied" uses_value shop storefront '"logLevel":"debug"'
untouched() { is_deployed shop storefront && on "$CONTROLPLANE" 'grep -qx "replicaCount: 2" /course/6/values.yaml'; }
check "The values file was not modified" untouched
