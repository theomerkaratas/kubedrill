source /questions/_shared/exam.sh
fresh_dir /course/etcd/42
source /questions/_shared/etcd.sh
install_etcd_tools
node_sh <<'SH'
etcdctl --endpoints=https://127.0.0.1:2379 --cacert=/etc/kubernetes/pki/etcd/ca.crt --cert=/etc/kubernetes/pki/etcd/server.crt --key=/etc/kubernetes/pki/etcd/server.key snapshot save /course/etcd/42/night.db
SH
