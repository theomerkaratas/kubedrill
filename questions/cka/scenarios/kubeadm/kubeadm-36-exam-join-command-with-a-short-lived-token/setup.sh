source /questions/_shared/exam.sh
fresh_dir /course/kubeadm-36
node_sh <<'KUBEDRILL_SETUP'
for t in $(kubeadm token list 2>/dev/null | awk '/worker-rack-7/{print $1}'); do kubeadm token delete $t; done
KUBEDRILL_SETUP
