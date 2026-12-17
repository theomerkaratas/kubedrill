source /questions/_shared/exam.sh
eq "queue-peers is headless" h-queue svc/queue-peers '{.spec.clusterIP}' None
eq "It selects app=queue" h-queue svc/queue-peers '{.spec.selector.app}' queue
eq "The StatefulSet uses it" h-queue statefulset/queue '{.spec.serviceName}' queue-peers
soon "Both Pods are ready" '[ "$(kubectl -n h-queue get statefulset queue -o jsonpath="{.status.readyReplicas}")" = 2 ]'
