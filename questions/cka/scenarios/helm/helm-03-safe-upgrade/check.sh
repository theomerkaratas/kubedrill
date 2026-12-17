has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "Release orion-web is deployed with chart 6.7.1" has_chart team-orion orion-web podinfo-6.7.1
check "The Deployment has 3 replicas" value_is team-orion orion-web-podinfo '{.spec.replicas}' 3
check "replicaCount=3 is set in the Release values" uses_value team-orion orion-web '"replicaCount":3'
upgraded() { has_chart team-orion orion-web podinfo-6.7.1 && uses_value team-orion orion-web "$1"; }
check "ui.message was preserved through the upgrade" upgraded '"message":"Orion production"'
check "ui.color was preserved through the upgrade" upgraded '"color":"#ff8800"'
check "logLevel was preserved through the upgrade" upgraded '"logLevel":"warn"'
