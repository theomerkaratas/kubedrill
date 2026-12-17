source /questions/_shared/exam.sh
run "It reports healthy" 'grep -q "is healthy" /course/etcd/41/health.txt'
