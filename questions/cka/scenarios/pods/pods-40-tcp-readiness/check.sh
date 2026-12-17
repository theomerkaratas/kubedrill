source /questions/_shared/exam.sh
eq "TCP probe on 6379" pods-40 pod/kv '{.spec.containers[0].readinessProbe.tcpSocket.port}' 6379
soon "kv is ready" '[ "$(kubectl -n pods-40 get pod kv -o jsonpath="{.status.containerStatuses[0].ready}")" = true ]'
