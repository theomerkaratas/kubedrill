source /questions/_shared/learn.sh
check "It follows app=cache" is sc12 pod/app '{.spec.affinity.podAffinity.requiredDuringSchedulingIgnoredDuringExecution[0].labelSelector.matchLabels.app}' 'cache'
same() { [ "$(kubectl -n sc12 get pod app -o jsonpath='{.spec.nodeName}')" = "$(kubectl -n sc12 get pod cache -o jsonpath='{.spec.nodeName}')" ]; }
check "Both run on the same node" same
