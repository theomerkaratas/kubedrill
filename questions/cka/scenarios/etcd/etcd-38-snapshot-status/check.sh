source /questions/_shared/exam.sh
run "The table is saved" 'grep -qi "total keys" /course/etcd/38/status.txt'
