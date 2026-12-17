source /questions/_shared/exam.sh
fresh_dir /course/kubeconfig/32
node_sh <<'SH'
for c in dev prod; do kubectl config --kubeconfig /course/kubeconfig/32/config set-context $c --cluster=$c --user=$c >/dev/null; done
kubectl config --kubeconfig /course/kubeconfig/32/config use-context dev
SH
