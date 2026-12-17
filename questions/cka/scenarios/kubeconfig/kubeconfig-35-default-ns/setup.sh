source /questions/_shared/exam.sh
fresh_dir /course/kubeconfig/35
node_sh <<'SH'
kubectl config --kubeconfig /course/kubeconfig/35/config set-context work --cluster=c --user=u >/dev/null
SH
