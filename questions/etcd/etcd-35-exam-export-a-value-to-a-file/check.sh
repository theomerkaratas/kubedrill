source /questions/_shared/exam.sh
run "The file has exactly the value" '[ "$(cat /course/etcd-35/motd)" = maintenance-sunday ]'
