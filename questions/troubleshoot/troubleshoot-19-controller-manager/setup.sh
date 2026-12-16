source /questions/_shared/troubleshoot.sh
broken_cluster
remote 'sed -i "s|--kubeconfig=/etc/kubernetes/controller-manager.conf|--kubeconfig=/etc/kubernetes/controller-mgr.conf|" /etc/kubernetes/manifests/kube-controller-manager.yaml
  sleep 25
  kubectl create deployment api --image=nginx:1.25-alpine'
