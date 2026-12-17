source /questions/_shared/learn.sh
check "Image is httpd:2-alpine" is project-yak daemonset/cache-warmer '{.spec.template.spec.containers[0].image}' 'httpd:2-alpine'
check "Label id=cache-warmer" is project-yak daemonset/cache-warmer '{.metadata.labels.id}' 'cache-warmer'
check "Label team=storage" is project-yak daemonset/cache-warmer '{.metadata.labels.team}' 'storage'
check "CPU request is 12m" is project-yak daemonset/cache-warmer '{.spec.template.spec.containers[0].resources.requests.cpu}' '12m'
check "Memory request is 20Mi" is project-yak daemonset/cache-warmer '{.spec.template.spec.containers[0].resources.requests.memory}' '20Mi'
on_cp() { kubectl -n project-yak get pods -l id=cache-warmer --field-selector spec.nodeName=$CONTROLPLANE,status.phase=Running -o name | grep -q .; }
on_worker() { kubectl -n project-yak get pods -l id=cache-warmer --field-selector spec.nodeName=$WORKER,status.phase=Running -o name | grep -q .; }
check "A Pod runs on the control plane" on_cp
check "A Pod runs on the worker" on_worker
