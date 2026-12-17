source /questions/_shared/exam.sh
eq "onyx-pod is on cka-control-plane" j-manual pod/onyx-pod '{.spec.nodeName}' cka-control-plane
eq "onyx-pod is running" j-manual pod/onyx-pod '{.status.phase}' Running
run "onyx-pod has no control plane toleration" 'out=$(kubectl -n j-manual get pod onyx-pod -o jsonpath="{.spec.tolerations}") && ! grep -q control-plane <<<"$out"'
run "The control plane taint is still there" 'kubectl get node cka-control-plane -o jsonpath="{.spec.taints[*].key}" | grep -q node-role.kubernetes.io/control-plane'
eq "ember-pod is on cka-worker" j-manual pod/ember-pod '{.spec.nodeName}' cka-worker
soon "The scheduler is running again" 'kubectl -n kube-system get pods -l component=kube-scheduler -o jsonpath="{.items[*].status.containerStatuses[0].ready}" | grep -q true'
