source /questions/_shared/exam.sh
eq "CPU request is 20m" e-agents ds/disk-agent '{.spec.template.spec.containers[0].resources.requests.cpu}' 20m
eq "Memory request is 32Mi" e-agents ds/disk-agent '{.spec.template.spec.containers[0].resources.requests.memory}' 32Mi
soon "It is ready on the control plane" 'kubectl -n e-agents get pods -l "$(kubectl -n e-agents get ds disk-agent -o go-template="{{range \$k, \$v := .spec.selector.matchLabels}}{{\$k}}={{\$v}}{{end}}")" --field-selector spec.nodeName=cka-control-plane,status.phase=Running -o name | grep -q pod'
soon "It is ready on the worker" 'kubectl -n e-agents get pods --field-selector spec.nodeName=cka-worker,status.phase=Running -o name | grep -q disk-agent'
