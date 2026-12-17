source /questions/_shared/exam.sh
run "The ClusterConfiguration is saved" '[ "$(cat /course/kubeadm/51/cluster.yaml)" = "$(kubectl -n kube-system get configmap kubeadm-config -o jsonpath="{.data.ClusterConfiguration}")" ]'
