k='kubectl --kubeconfig /root/.kube/config'
cfg() { on kube-new "$k -n kube-system get configmap kubeadm-config -o yaml" | grep -qF "$1"; }
check "kubectl is set up for root on kube-new" on kube-new "$k get node kube-new"
check "The cluster is called staging" cfg 'clusterName: staging'
check "The Service network is 10.150.0.0/16" cfg 'serviceSubnet: 10.150.0.0/16'
check "The Pod network is 10.210.0.0/16" cfg 'podSubnet: 10.210.0.0/16'
check "The kubernetes Service got an address from the new range" on kube-new "[ \"\$($k get service kubernetes -o jsonpath='{.spec.clusterIP}')\" = 10.150.0.1 ]"
