source /questions/_shared/exam.sh
source /questions/_shared/nodes.sh
new_node kube-new
on kube-new 'kubeadm init --kubernetes-version "$(kubeadm version -o short)" --ignore-preflight-errors=all --pod-network-cidr=10.81.0.0/16 > /var/log/kubeadm-init.log 2>&1 || { tail -30 /var/log/kubeadm-init.log; exit 1; }'
on kube-new 'mkdir -p /root/.kube && sed "s|:6443|:6433|" /etc/kubernetes/admin.conf > /root/.kube/config && grep -q ":6433" /root/.kube/config'
