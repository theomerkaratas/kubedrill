source /questions/_shared/exam.sh
run "It is right" '[ "$(xargs < /course/nodes/38/max.txt)" = "$(kubectl get node cka-worker -o jsonpath="{.status.allocatable.pods}")" ]'
