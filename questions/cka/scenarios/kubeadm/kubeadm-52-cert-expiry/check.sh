source /questions/_shared/exam.sh
run "The report covers the API server certificate" 'grep -q "apiserver-kubelet-client" /course/kubeadm/52/expiry.txt'
