source /questions/_shared/exam.sh
run "The Pod subnet is set" "grep -Eq 'podSubnet: *.?10.250.0.0/16' /course/kubeadm-44/init.yaml"
run "The file is valid" 'kubeadm config validate --config /course/kubeadm-44/init.yaml'
