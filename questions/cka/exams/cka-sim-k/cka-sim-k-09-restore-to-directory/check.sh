source /questions/_shared/exam.sh
run "The data directory was restored" 'test -s /course/sim-k/9/default.etcd/member/snap/db'
run "It holds the data of the snapshot" 'grep -qa restored-fine /course/sim-k/9/default.etcd/member/snap/db'
