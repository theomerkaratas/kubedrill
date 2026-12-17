source /questions/_shared/exam.sh
soon "A Pod runs on the control plane" 'kubectl -n l-collect get pods --field-selector=spec.nodeName=cka-control-plane,status.phase=Running -o name | grep -q log-collector'
soon "A Pod runs on the worker" 'kubectl -n l-collect get pods --field-selector=spec.nodeName=cka-worker,status.phase=Running -o name | grep -q log-collector'
