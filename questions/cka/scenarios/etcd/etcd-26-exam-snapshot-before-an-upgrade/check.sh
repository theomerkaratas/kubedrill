source /questions/_shared/exam.sh
run "The snapshot is valid and has the data" 'etcdutl snapshot status /course/etcd-26/pre-upgrade.db -w json | grep -q revision'
