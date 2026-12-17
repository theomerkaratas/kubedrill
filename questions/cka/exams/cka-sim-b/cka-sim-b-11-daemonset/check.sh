source /questions/_shared/learn.sh
check "Image is nginx:1-alpine" is project-ibex daemonset/node-probe '{.spec.template.spec.containers[0].image}' 'nginx:1-alpine'
check "Label id=node-probe" is project-ibex daemonset/node-probe '{.metadata.labels.id}' 'node-probe'
check "Label team=platform" is project-ibex daemonset/node-probe '{.metadata.labels.team}' 'platform'
check "CPU request is 20m" is project-ibex daemonset/node-probe '{.spec.template.spec.containers[0].resources.requests.cpu}' '20m'
check "Memory request is 32Mi" is project-ibex daemonset/node-probe '{.spec.template.spec.containers[0].resources.requests.memory}' '32Mi'
on_cp() { kubectl -n project-ibex get pods -l id=node-probe --field-selector spec.nodeName=$CONTROLPLANE,status.phase=Running -o name | grep -q .; }
on_worker() { kubectl -n project-ibex get pods -l id=node-probe --field-selector spec.nodeName=$WORKER,status.phase=Running -o name | grep -q .; }
check "A Pod runs on the control plane" on_cp
check "A Pod runs on the worker" on_worker
