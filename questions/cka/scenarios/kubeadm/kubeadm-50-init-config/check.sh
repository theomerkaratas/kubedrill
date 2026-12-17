source /questions/_shared/exam.sh
run "It validates" 'kubeadm config validate --config /course/kubeadm/50/init.yaml'
run "Pod subnet" 'grep -q "podSubnet: *10.99.0.0/16" /course/kubeadm/50/init.yaml'
run "Service subnet" 'grep -q "serviceSubnet: *10.111.0.0/16" /course/kubeadm/50/init.yaml'
