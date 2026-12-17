source /questions/_shared/learn.sh
check "args are set" is pd02 pod/app '{.spec.containers[0].args}' '["nginx-debug","-g","daemon off;"]'
n() { [ -z "$(kubectl -n pd02 get pod app -o jsonpath='{.spec.containers[0].command}')" ]; }
check "command is not set" n
