source /questions/_shared/exam.sh
run "It is right" '[ "$(xargs < /course/nodenet/38/mtu.txt)" = "$(cat /sys/class/net/eth0/mtu)" ]'
