source /questions/_shared/exam.sh
run "The snapshot is valid" 'etcdutl snapshot status /course/etcd/37/live.db'
