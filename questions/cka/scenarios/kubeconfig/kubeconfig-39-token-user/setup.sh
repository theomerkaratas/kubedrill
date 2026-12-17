source /questions/_shared/exam.sh
fresh_dir /course/kubeconfig/39
node_sh <<'SH'
kubectl config --kubeconfig /course/kubeconfig/39/config set-cluster lab --server=https://cka-control-plane:6443 >/dev/null
SH
