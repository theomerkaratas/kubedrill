source /questions/_shared/learn.sh
check "Image is httpd:2-alpine" is project-puma daemonset/log-shipper '{.spec.template.spec.containers[0].image}' 'httpd:2-alpine'
check "Label id=log-shipper" is project-puma daemonset/log-shipper '{.metadata.labels.id}' 'log-shipper'
check "Label team=observability" is project-puma daemonset/log-shipper '{.metadata.labels.team}' 'observability'
check "CPU request is 15m" is project-puma daemonset/log-shipper '{.spec.template.spec.containers[0].resources.requests.cpu}' '15m'
check "Memory request is 24Mi" is project-puma daemonset/log-shipper '{.spec.template.spec.containers[0].resources.requests.memory}' '24Mi'
on_cp() { kubectl -n project-puma get pods -l id=log-shipper --field-selector spec.nodeName=$CONTROLPLANE,status.phase=Running -o name | grep -q .; }
on_worker() { kubectl -n project-puma get pods -l id=log-shipper --field-selector spec.nodeName=$WORKER,status.phase=Running -o name | grep -q .; }
check "A Pod runs on the control plane" on_cp
check "A Pod runs on the worker" on_worker
