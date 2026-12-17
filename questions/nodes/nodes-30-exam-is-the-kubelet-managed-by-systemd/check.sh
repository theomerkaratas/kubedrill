source /questions/_shared/exam.sh
run "enabled" '[ "$(cat /course/nodes-30/enabled)" = "$(systemctl is-enabled kubelet)" ]'
run "active" '[ "$(cat /course/nodes-30/active)" = active ]'
