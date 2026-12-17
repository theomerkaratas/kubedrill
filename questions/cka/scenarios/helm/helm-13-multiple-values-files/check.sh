has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "Release portal is deployed in Namespace portal with chart 6.7.1" has_chart portal portal podinfo-6.7.1
check "eu.yaml wins for the replica count (2)" value_is portal portal-podinfo '{.spec.replicas}' 2
check "eu.yaml wins for ui.message" uses_value portal portal '"message":"Portal EU"'
check "ui.color from common.yaml is kept" uses_value portal portal '"color":"#333333"'
check "logLevel is error" uses_value portal portal '"logLevel":"error"'
untouched() { is_deployed portal portal && on "$CONTROLPLANE" 'grep -qx "logLevel: info" /course/13/common.yaml && grep -qx "logLevel: debug" /course/13/eu.yaml'; }
check "The values files were not modified" untouched
