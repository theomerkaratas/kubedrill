source /questions/_shared/exam.sh
fresh_dir /course/kubeadm-37
node_sh <<'KUBEDRILL_SETUP'
for i in leak42 keep42; do kubeadm token delete $i 2>/dev/null || true; kubeadm token create $i.0123456789abcdef; done
KUBEDRILL_SETUP
