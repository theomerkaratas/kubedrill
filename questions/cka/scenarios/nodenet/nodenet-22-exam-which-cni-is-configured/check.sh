source /questions/_shared/exam.sh
run "The file name is correct" '[ "$(tr -d "[:space:]" < /course/nodenet-22/file)" = "$(ls /etc/cni/net.d | head -1)" ]'
