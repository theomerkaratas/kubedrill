source /questions/_shared/exam.sh
eq "Required pod affinity to app=cache" sx-fast pod/api '{.spec.affinity.podAffinity.requiredDuringSchedulingIgnoredDuringExecution[0].labelSelector.matchLabels.app}' cache
soon "Both run on the same node" '[ "$(kubectl -n sx-fast get pod api -o jsonpath={.spec.nodeName})" = "$(kubectl -n sx-fast get pod cache -o jsonpath={.spec.nodeName})" ]'
