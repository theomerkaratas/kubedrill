source /questions/_shared/exam.sh
eq "heartbeat is an init container" ckad-native-sidecar job/export '{.spec.template.spec.initContainers[0].name}' heartbeat
eq "heartbeat has restartPolicy Always" ckad-native-sidecar job/export '{.spec.template.spec.initContainers[0].restartPolicy}' Always
eq "main is the only regular container" ckad-native-sidecar job/export '{.spec.template.spec.containers[*].name}' main
soon "The Job completed" '[ "$(kubectl -n ckad-native-sidecar get job export -o jsonpath="{.status.succeeded}")" = 1 ]'
