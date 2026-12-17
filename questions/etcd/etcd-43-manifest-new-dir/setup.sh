source /questions/_shared/exam.sh
fresh_dir /course/etcd/43
on "$CONTROLPLANE" "cp /etc/kubernetes/manifests/etcd.yaml /course/etcd/43/etcd.yaml"
