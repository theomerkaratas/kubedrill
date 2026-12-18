source /questions/_shared/exam.sh
eq "Memory limit is 128Mi" ckad-downward-api pod/whoami '{.spec.containers[0].resources.limits.memory}' 128Mi
soon "POD_NAME is whoami" 'kubectl -n ckad-downward-api exec whoami -- env | grep -qx "POD_NAME=whoami"'
soon "POD_NAMESPACE is the Namespace" 'kubectl -n ckad-downward-api exec whoami -- env | grep -qx "POD_NAMESPACE=ckad-downward-api"'
soon "NODE_NAME is the node of the Pod" '[ "$(kubectl -n ckad-downward-api exec whoami -- printenv NODE_NAME)" = "$(kubectl -n ckad-downward-api get pod whoami -o jsonpath="{.spec.nodeName}")" ]'
soon "MEM_LIMIT_MI is 128" 'kubectl -n ckad-downward-api exec whoami -- env | grep -qx "MEM_LIMIT_MI=128"'
