source /questions/_shared/exam.sh
run "It is right" '[ "$(xargs < /course/nodenet/39/cni.txt)" = "$(ls /etc/cni/net.d | head -1)" ]'
