source /questions/_shared/exam.sh
run "scheduler.yaml is a kube-scheduler Pod" 'grep -q "kind: Pod" /course/kubeadm/55/scheduler.yaml && grep -q "kube-scheduler" /course/kubeadm/55/scheduler.yaml'
