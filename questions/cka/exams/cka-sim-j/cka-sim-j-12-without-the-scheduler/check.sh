source /questions/_shared/exam.sh
k='kubectl --request-timeout=10s'
field() { on kube-sched "[ \"\$($k -n j-manual get pod $1 -o jsonpath='$2')\" = '$3' ]"; }
lab() { local i; for i in 1 2 3 4 5 6; do on kube-sched "$1" && return 0; sleep 5; done; return 1; }

check "onyx-pod is on kube-sched" field onyx-pod '{.spec.nodeName}' kube-sched
check "onyx-pod is running" field onyx-pod '{.status.phase}' Running
check "onyx-pod has no control plane toleration" on kube-sched "out=\$($k -n j-manual get pod onyx-pod -o jsonpath='{.spec.tolerations}') && ! grep -q control-plane <<<\"\$out\""
check "The control plane taint is still there" on kube-sched "$k get node kube-sched -o jsonpath='{.spec.taints[*].key}' | grep -q node-role.kubernetes.io/control-plane"
check "ember-pod is on kube-sched-worker" field ember-pod '{.spec.nodeName}' kube-sched-worker
check "The scheduler is running again" lab "$k -n kube-system get pods -l component=kube-scheduler -o jsonpath='{.items[*].status.containerStatuses[0].ready}' | grep -q true"
