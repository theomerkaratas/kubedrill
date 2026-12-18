source /questions/_shared/exam.sh
eq "Image is busybox:1.36" ckad-daemonset-all-nodes ds/node-agent '{.spec.template.spec.containers[0].image}' busybox:1.36
soon "A Pod is ready on every node" '[ "$(kubectl -n ckad-daemonset-all-nodes get ds node-agent -o jsonpath="{.status.numberReady}")" = "$(kubectl get nodes --no-headers | wc -l)" ]'
soon "One Pod per node is scheduled" '[ "$(kubectl -n ckad-daemonset-all-nodes get ds node-agent -o jsonpath="{.status.desiredNumberScheduled}")" = "$(kubectl get nodes --no-headers | wc -l)" ]'
