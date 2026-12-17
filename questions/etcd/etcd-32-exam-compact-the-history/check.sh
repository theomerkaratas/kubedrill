source /questions/_shared/exam.sh
run "Revision 2 has been compacted" 'etcdctl --endpoints=http://127.0.0.1:23790 get /k --rev=2 2>&1 | grep -q compacted'
