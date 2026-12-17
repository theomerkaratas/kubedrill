source /questions/_shared/exam.sh
check "The kubelet on kube-new is running" on kube-new 'systemctl is-active --quiet kubelet'
again() { local i; for i in 1 2 3 4 5 6; do on kube-new 'kubectl --kubeconfig /etc/kubernetes/admin.conf --request-timeout=5s get nodes' && return 0; sleep 5; done; return 1; }
check "kubectl works on kube-new" again
