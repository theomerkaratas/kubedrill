source /questions/_shared/exam.sh
fresh_dir /course/kubeconfig/36
node_sh <<'SH'
for u in kerem lale; do kubectl config --kubeconfig /course/kubeconfig/36/config set-credentials $u --token=t-$u >/dev/null; done
SH
