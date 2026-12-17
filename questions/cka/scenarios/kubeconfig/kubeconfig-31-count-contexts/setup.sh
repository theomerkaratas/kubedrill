source /questions/_shared/exam.sh
fresh_dir /course/kubeconfig/31
node_sh <<'SH'
for c in dev qa prod; do kubectl config --kubeconfig /course/kubeconfig/31/config set-context $c --cluster=$c --user=$c >/dev/null; done
SH
