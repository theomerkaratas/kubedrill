source /questions/_shared/exam.sh
fresh_dir /course/sim-f/9
node_sh <<'SH'
sed -E 's|(server: https://.*):6443|\1:9999|' /etc/kubernetes/admin.conf > /course/sim-f/9/ops.kubeconfig
SH
