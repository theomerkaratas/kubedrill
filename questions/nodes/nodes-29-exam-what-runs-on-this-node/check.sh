source /questions/_shared/exam.sh
run "Only the worker Pod is listed" '[ "$(cat /course/nodes-29/pods)" = pod/on-worker ]'
