source /questions/_shared/learn.sh
v() { [ "$(kubectl -n pd04 exec app -- printenv MEM_MB)" = 128 ]; }
check "MEM_MB is 128" v
check "It is taken from the limit" is pd04 pod/app '{.spec.containers[0].env[0].valueFrom.resourceFieldRef.resource}' 'limits.memory'
