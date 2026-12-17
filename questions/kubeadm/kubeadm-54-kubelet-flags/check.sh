source /questions/_shared/exam.sh
run "The path is right" '[ "$(xargs < /course/kubeadm/54/kubelet-config-path.txt)" = /var/lib/kubelet/config.yaml ]'
