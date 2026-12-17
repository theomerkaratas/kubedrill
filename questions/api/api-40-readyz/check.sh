source /questions/_shared/exam.sh
run "The etcd check is listed" 'grep -q "etcd" /course/api/40/readyz.txt && grep -q "readyz check passed" /course/api/40/readyz.txt'
