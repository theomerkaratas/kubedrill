source /questions/_shared/exam.sh
run "The data directory exists" 'test -s /course/etcd/42/restored/member/snap/db'
