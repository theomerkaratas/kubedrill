source /questions/_shared/exam.sh
fresh_dir /course/kubeconfig/37
node_sh <<'SH'
for x in a b; do kubectl config --kubeconfig /course/kubeconfig/37/$x.conf set-context ctx-$x --cluster=$x --user=$x >/dev/null; done
SH
