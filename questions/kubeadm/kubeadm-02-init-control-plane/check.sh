k='kubectl --kubeconfig /root/.kube/config'
check "A control plane is running on kube-new" on kube-new 'kubectl --kubeconfig /etc/kubernetes/admin.conf get --raw=/readyz'
check "kubectl is set up for root" on kube-new "$k get node kube-new"
check "The cluster runs Kubernetes v1.35.0" on kube-new "$k -n kube-system get configmap kubeadm-config -o yaml | grep -q 'kubernetesVersion: v1.35.0'"
check "The Pod network CIDR is 10.200.0.0/16" on kube-new "$k -n kube-system get configmap kubeadm-config -o yaml | grep -q 'podSubnet: 10.200.0.0/16'"
