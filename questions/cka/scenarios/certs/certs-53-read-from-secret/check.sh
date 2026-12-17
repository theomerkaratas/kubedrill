source /questions/_shared/exam.sh
run "The CN is right" '[ "$(xargs < /course/certs/53/cn.txt)" = billing.kubedrill.local ]'
