source /questions/_shared/exam.sh
source /questions/_shared/nodes.sh
new_node kube-new
on kube-new 'kubeadm init --kubernetes-version "$(kubeadm version -o short)" --ignore-preflight-errors=all --pod-network-cidr=10.77.0.0/16 > /var/log/kubeadm-init.log 2>&1 || { tail -30 /var/log/kubeadm-init.log; exit 1; }'
on kube-new 'systemctl disable --now kubelet
  sed -i "s|--client-ca-file=/etc/kubernetes/pki/ca.crt|--client-ca-file=/etc/kubernetes/pki/ca-missing.crt|" /etc/kubernetes/manifests/kube-apiserver.yaml
  grep -q ca-missing /etc/kubernetes/manifests/kube-apiserver.yaml
  for id in $(crictl ps -q); do crictl stop "$id" >/dev/null 2>&1 || true; done'
