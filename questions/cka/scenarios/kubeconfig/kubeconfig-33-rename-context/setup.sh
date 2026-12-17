source /questions/_shared/exam.sh
fresh_dir /course/kubeconfig/33
node_sh <<'SH'
kubectl config --kubeconfig /course/kubeconfig/33/config set-context ctx-1 --cluster=c1 --user=u1 >/dev/null
SH
