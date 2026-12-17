source /questions/_shared/exam.sh
check "The API server probe is repaired" on kube-new '! grep -q "port: 6444" /etc/kubernetes/manifests/kube-apiserver.yaml'
check "The controller-manager probe is repaired" on kube-new '! grep -q "port: 10267" /etc/kubernetes/manifests/kube-controller-manager.yaml'
again() { local i; for i in 1 2 3 4 5 6 7 8; do on kube-new 'kubectl --kubeconfig /etc/kubernetes/admin.conf --request-timeout=5s get nodes' && return 0; sleep 6; done; return 1; }
check "kubectl works on kube-new" again
