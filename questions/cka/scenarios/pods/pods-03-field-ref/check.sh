source /questions/_shared/learn.sh
v() { [ "$(kubectl -n pd03 exec app -- printenv NODE)" = "$(kubectl -n pd03 get pod app -o jsonpath='{.spec.nodeName}')" ]; }
check "NODE matches the real node" v
check "It comes from the downward API" is pd03 pod/app '{.spec.containers[0].env[?(@.name=="NODE")].valueFrom.fieldRef.fieldPath}' 'spec.nodeName'
