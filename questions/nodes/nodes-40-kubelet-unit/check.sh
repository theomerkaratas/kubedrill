source /questions/_shared/exam.sh
run "It is right" '[ "$(xargs < /course/nodes/40/enabled.txt)" = "$(systemctl is-enabled kubelet || true)" ]'
