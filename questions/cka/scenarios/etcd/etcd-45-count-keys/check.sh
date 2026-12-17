source /questions/_shared/exam.sh
run "There are 5" '[ "$(xargs < /course/etcd/45/count.txt)" = 5 ]'
