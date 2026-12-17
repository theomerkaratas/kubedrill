source /questions/_shared/exam.sh
source /questions/_shared/etcd.sh
check "/locks/deploy has the value" key_is /locks/deploy release-42
run "It is attached to a 3600s lease" 'e="etcdctl --endpoints=http://127.0.0.1:23790"; id=$($e lease list | tail -1); $e lease timetolive $id --keys | grep -q "3600s.*/locks/deploy"'
