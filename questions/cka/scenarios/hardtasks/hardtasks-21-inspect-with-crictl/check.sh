source /questions/_shared/constraint.sh
run "id is the full container ID" '[ "$(tr -d "[:space:]" < /course/hard/21/id)" = "$(crictl ps -q --no-trunc --state Running --label io.kubernetes.pod.name=ledger-api --label io.kubernetes.pod.namespace=hard-runtime)" ]'
run "pid is the PID on the node" '[ "$(tr -d "[:space:]" < /course/hard/21/pid)" = "$(crictl inspect $(crictl ps -q --state Running --label io.kubernetes.pod.name=ledger-api --label io.kubernetes.pod.namespace=hard-runtime) | jq .info.pid)" ]'
run "log has the container output" 'grep -q "ledger ready on shard 7" /course/hard/21/log'
