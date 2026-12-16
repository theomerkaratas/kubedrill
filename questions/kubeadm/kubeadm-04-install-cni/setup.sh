source /questions/_shared/nodes.sh
new_node kube-new
echo "Running kubeadm init on kube-new"
on kube-new 'kubeadm init --kubernetes-version v1.35.0 --pod-network-cidr 10.230.0.0/16 >/var/log/kubeadm-init.log 2>&1 || { tail -n 30 /var/log/kubeadm-init.log; exit 1; }
  mkdir -p /root/.kube && cp /etc/kubernetes/admin.conf /root/.kube/config
  sed "s|{{ .PodSubnet }}|CHANGE_ME|" /kind/manifests/default-cni.yaml > /root/cni.yaml'
