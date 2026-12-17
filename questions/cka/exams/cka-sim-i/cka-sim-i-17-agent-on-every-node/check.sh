source /questions/_shared/exam.sh
eq "It uses busybox:1.36" i-agents daemonset/log-shipper '{.spec.template.spec.containers[0].image}' busybox:1.36
soon "A Pod runs on the control plane" 'kubectl -n i-agents get pods --field-selector=spec.nodeName=cka-control-plane,status.phase=Running -o name | grep -q log-shipper'
soon "A Pod runs on the worker" 'kubectl -n i-agents get pods --field-selector=spec.nodeName=cka-worker,status.phase=Running -o name | grep -q log-shipper'
