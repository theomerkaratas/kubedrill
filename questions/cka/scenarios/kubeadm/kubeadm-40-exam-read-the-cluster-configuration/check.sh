source /questions/_shared/exam.sh
run "Pod subnet is correct" '[ "$(tr -d "[:space:]" < /course/kubeadm-40/pods)" = "$(kubectl -n kube-system get cm kubeadm-config -o jsonpath="{.data.ClusterConfiguration}" | awk "/podSubnet:/{print \$2}")" ]'
run "Service subnet is correct" '[ "$(tr -d "[:space:]" < /course/kubeadm-40/services)" = "$(kubectl -n kube-system get cm kubeadm-config -o jsonpath="{.data.ClusterConfiguration}" | awk "/serviceSubnet:/{print \$2}")" ]'
