source /questions/_shared/constraint.sh
eq "broker-peers is headless" hard-queue service/broker-peers '{.spec.clusterIP}' None
eq "broker is governed by broker-peers" hard-queue statefulset/broker '{.spec.serviceName}' broker-peers
eq "Both replicas are ready" hard-queue statefulset/broker '{.status.readyReplicas}' 2
eq "broker-0 has its own claim" hard-queue pvc/data-broker-0 '{.status.phase}' Bound
eq "broker-1 has its own claim" hard-queue pvc/data-broker-1 '{.status.phase}' Bound
run "broker-0 is the leader" '[ "$(kubectl -n hard-queue exec broker-0 -- cat /data/role)" = leader ]'
run "broker-1 is a follower" '[ "$(kubectl -n hard-queue exec broker-1 -- cat /data/role)" = follower ]'
