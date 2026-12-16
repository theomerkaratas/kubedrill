source /questions/_shared/troubleshoot.sh
check "kube-controller-manager uses the correct kubeconfig" remote 'grep -q -- "- --kubeconfig=/etc/kubernetes/controller-manager.conf" /etc/kubernetes/manifests/kube-controller-manager.yaml'
check "Deployment api is running" remote 'kubectl rollout status deployment/api --timeout=45s'
