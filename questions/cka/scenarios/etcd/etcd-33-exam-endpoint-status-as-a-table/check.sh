source /questions/_shared/exam.sh
run "status is a table for this endpoint" "grep -q '127.0.0.1:23790' /course/etcd-33/status && grep -q '+--' /course/etcd-33/status"
