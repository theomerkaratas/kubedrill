is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "The Service is of type NodePort" is k-docs service/docs-site '{.spec.type}' NodePort
check "The Service uses node port 30930" is k-docs service/docs-site '{.spec.ports[0].nodePort}' 30930
base() { is k-docs service/docs-site '{.spec.type}' NodePort && on "$CONTROLPLANE" '! grep -q NodePort /course/k30/base/service.yaml'; }
check "The base was not modified" base
