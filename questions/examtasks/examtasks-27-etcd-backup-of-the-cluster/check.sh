source /questions/_shared/exam.sh
run "The snapshot is valid and contains the cluster" 'etcdutl snapshot status /course/examtasks/27/cluster.db -w json | grep -q revision && grep -aq /registry/namespaces/kube-system /course/examtasks/27/cluster.db'
run "The status table is saved" 'grep -qi "revision" /course/examtasks/27/status && grep -q "+" /course/examtasks/27/status'
check "The data directory is right" file_is /course/examtasks/27/data-dir /var/lib/etcd
