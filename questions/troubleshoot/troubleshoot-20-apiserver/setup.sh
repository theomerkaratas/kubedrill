source /questions/_shared/troubleshoot.sh
broken_cluster
remote 'sed -i "s|--etcd-servers=https://127.0.0.1:2379|--etcd-servers=https://127.0.0.1:2397|" /etc/kubernetes/manifests/kube-apiserver.yaml
  for i in $(seq 60); do kubectl get --raw=/readyz --request-timeout=2s >/dev/null 2>&1 || exit 0; sleep 2; done
  exit 1'
