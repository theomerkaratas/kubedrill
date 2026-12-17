source /questions/_shared/exam.sh
run "It lists the API server image of this version" 'grep -q "kube-apiserver:$(kubeadm version -o short)" /course/kubeadm-41/images'
run "It lists etcd" 'grep -q etcd /course/kubeadm-41/images'
