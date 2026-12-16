source /questions/_shared/etcd.sh
check "members.txt contains the member list as a table" cp_run 'grep -q "+--" /course/etcd2/members.txt && grep -q "started" /course/etcd2/members.txt && grep -q "cka-control-plane" /course/etcd2/members.txt'
check "status.txt contains the endpoint status as a table" cp_run 'grep -q "+--" /course/etcd2/status.txt && grep -qi "DB SIZE" /course/etcd2/status.txt'
