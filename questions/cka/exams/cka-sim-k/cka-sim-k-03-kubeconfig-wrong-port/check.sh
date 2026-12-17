source /questions/_shared/exam.sh
check "kubectl works with the default kubeconfig" on kube-new 'env -u KUBECONFIG HOME=/root kubectl --request-timeout=10s get nodes'
