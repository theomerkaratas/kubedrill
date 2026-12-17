source /questions/_shared/exam.sh
run "It is the west server" '[ "$(xargs < /course/kubeconfig/34/server.txt)" = https://10.9.9.9:6443 ]'
