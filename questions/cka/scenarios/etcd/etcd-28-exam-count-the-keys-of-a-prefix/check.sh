source /questions/_shared/exam.sh
run "The count is 7" '[ "$(tr -d "[:space:]" < /course/etcd-28/count)" = 7 ]'
