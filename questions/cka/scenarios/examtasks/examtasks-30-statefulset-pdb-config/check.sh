source /questions/_shared/exam.sh
eq "3 replicas are ready" team-pavo sts/queue '{.status.readyReplicas}' 3
eq "The StatefulSet is governed by Service queue" team-pavo sts/queue '{.spec.serviceName}' queue
soon "queue-0 reads max_connections from /etc/queue" '[ "$(kubectl -n team-pavo exec queue-0 -- cat /etc/queue/max_connections)" = 250 ]'
eq "The budget keeps 2 available" team-pavo pdb/queue '{.spec.minAvailable}' 2
eq "The budget selects the Pods" team-pavo pdb/queue '{.spec.selector.matchLabels.app}' queue
