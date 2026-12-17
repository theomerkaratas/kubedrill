source /questions/_shared/exam.sh
fresh_dir /course/kubeconfig/38
on "$CONTROLPLANE" "sed 's|:6443|:6344|' /etc/kubernetes/admin.conf > /course/kubeconfig/38/admin.conf"
