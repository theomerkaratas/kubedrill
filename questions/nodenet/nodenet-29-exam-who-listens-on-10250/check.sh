source /questions/_shared/exam.sh
run "The process is correct" '[ "$(tr -d "[:space:]" < /course/nodenet-29/process)" = kubelet ]'
