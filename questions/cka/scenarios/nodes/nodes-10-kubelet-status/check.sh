source /questions/_shared/learn.sh
k() { on "$CONTROLPLANE" 'grep -q "kubelet" /course/nd10/kubelet.log'; }
check "kubelet.log contains kubelet log lines" k
