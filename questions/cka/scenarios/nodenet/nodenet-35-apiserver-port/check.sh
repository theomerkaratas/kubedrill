source /questions/_shared/exam.sh
run "It is kube-apiserver" '[ "$(xargs < /course/nodenet/35/proc.txt)" = kube-apiserver ]'
