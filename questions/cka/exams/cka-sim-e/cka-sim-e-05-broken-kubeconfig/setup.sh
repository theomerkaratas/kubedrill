source /questions/_shared/exam.sh
fresh_dir /course/sim-e/5
node_sh <<'SH'
sed -E 's|server: (https://.*):6443|server: \1:6444|; s|^current-context: .*|current-context: kubernetes-admin/course/sim-e/5staging|' /etc/kubernetes/admin.conf > /course/sim-e/5/kubeconfig
SH
