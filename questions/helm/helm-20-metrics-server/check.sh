has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "Release metrics-server is deployed with chart 3.12.2" has_chart kube-system metrics-server metrics-server-3.12.2
flag() { kubectl -n kube-system get deployment metrics-server -o jsonpath='{.spec.template.spec.containers[0].args}' | grep -q -- --kubelet-insecure-tls; }
check "It runs with --kubelet-insecure-tls" flag
check "The metrics-server Pod is ready" kubectl -n kube-system rollout status deployment/metrics-server --timeout=30s
check "kubectl top nodes works" kubectl top nodes
