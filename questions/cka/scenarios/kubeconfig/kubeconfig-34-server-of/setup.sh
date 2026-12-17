source /questions/_shared/exam.sh
fresh_dir /course/kubeconfig/34
node_sh <<'SH'
k="kubectl config --kubeconfig /course/kubeconfig/34/config"
$k set-cluster east --server=https://10.7.7.7:6443 >/dev/null
$k set-cluster west --server=https://10.9.9.9:6443 >/dev/null
$k set-context blue --cluster=west --user=a >/dev/null
$k set-context red --cluster=east --user=a >/dev/null
SH
