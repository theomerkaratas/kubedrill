source /questions/_shared/exam.sh
run "The control plane member is listed" 'grep -q cka-control-plane /course/etcd/40/members.txt'
