source /questions/_shared/learn.sh
check "Required affinity with operator In" is sc03 pod/api '{.spec.affinity.nodeAffinity.requiredDuringSchedulingIgnoredDuringExecution.nodeSelectorTerms[0].matchExpressions[0].operator}' In
check "Pod api runs on cka-worker" is sc03 pod/api '{.spec.nodeName}' cka-worker
