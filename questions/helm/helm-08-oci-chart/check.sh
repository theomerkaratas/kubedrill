has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "Chart 6.7.1 is unpacked in /course/8/podinfo" on "$CONTROLPLANE" "grep -Eq '^version: \"?6.7.1\"?' /course/8/podinfo/Chart.yaml"
check "Release edge-web is deployed in Namespace edge" has_chart edge edge-web podinfo-6.7.1
svc() { [ "$(kubectl -n edge get svc edge-web-podinfo -o jsonpath='{.spec.type}' 2>/dev/null)" = "$1" ]; }
check "The Service is of type NodePort" svc NodePort
port=$(kubectl -n edge get svc edge-web-podinfo -o jsonpath='{.spec.ports[?(@.name=="http")].nodePort}' 2>/dev/null)
check "The Service uses node port 31198" test "$port" = 31198
