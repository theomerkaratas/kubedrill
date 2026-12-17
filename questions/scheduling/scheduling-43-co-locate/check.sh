source /questions/_shared/exam.sh
eq "Affinity to app=cache" scheduling-43 pod/worker '{.spec.affinity.podAffinity.requiredDuringSchedulingIgnoredDuringExecution[0].labelSelector.matchLabels.app}' cache
soon "Same node" '[ "$(kubectl -n scheduling-43 get pod worker -o jsonpath="{.spec.nodeName}")" = "$(kubectl -n scheduling-43 get pod cache -o jsonpath="{.spec.nodeName}")" ]'
