source /questions/_shared/learn.sh
sn() { file_is /course/ax24/subnet.txt "$(kubectl -n kube-system get configmap kubeadm-config -o yaml | awk '/serviceSubnet/{print $2}')"; }
check "subnet.txt has the service subnet" sn
