source /questions/_shared/exam.sh
run "The key is right" '[ "$(xargs < /course/nodes/39/taint.txt)" = node-role.kubernetes.io/control-plane ]'
