source /questions/_shared/exam.sh
run "The cluster-wide Pod CIDR is in the file" 'want=$(kubectl -n kube-system get cm kubeadm-config -o yaml | awk "/podSubnet:/ {print \$2}"); [ -n "$want" ] && [ "$(tr -d "[:space:]" < /course/sim-f/13/pod-cidr)" = "$want" ]'
