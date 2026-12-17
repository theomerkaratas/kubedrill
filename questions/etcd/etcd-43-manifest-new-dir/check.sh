source /questions/_shared/exam.sh
run "hostPath is changed" 'grep -qE "path: /var/lib/etcd-restored$" /course/etcd/43/etcd.yaml'
run "--data-dir is unchanged" 'grep -qE -- "--data-dir=/var/lib/etcd$" /course/etcd/43/etcd.yaml'
