source /questions/_shared/exam.sh
fresh_ns etcd-45
fresh_dir /course/etcd/45
source /questions/_shared/etcd.sh
install_etcd_tools
for s in a b c d e; do kubectl -n etcd-45 create secret generic s-$s --from-literal=k=v; done
