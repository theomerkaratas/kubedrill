source /questions/_shared/exam.sh
run "The API server image is listed" 'grep -q "kube-apiserver:v1.35.0" /course/kubeadm/49/images.txt'
run "etcd is listed" 'grep -q etcd /course/kubeadm/49/images.txt'
