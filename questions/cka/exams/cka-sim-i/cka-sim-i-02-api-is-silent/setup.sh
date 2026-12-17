source /questions/_shared/exam.sh
source /questions/_shared/nodes.sh
new_node kube-new
on kube-new 'kubeadm init --kubernetes-version "$(kubeadm version -o short)" --ignore-preflight-errors=all --pod-network-cidr=10.79.0.0/16 > /var/log/kubeadm-init.log 2>&1 || { tail -30 /var/log/kubeadm-init.log; exit 1; }'
on kube-new 'systemctl disable --now kubelet
  sed -i "s|--etcd-servers=https://127.0.0.1:2379|--etcd-servers=https://127.0.0.1:2397|" /etc/kubernetes/manifests/kube-apiserver.yaml
  grep -q ":2397" /etc/kubernetes/manifests/kube-apiserver.yaml
  for id in $(crictl ps -q); do crictl stop "$id" >/dev/null 2>&1 || true; done'
