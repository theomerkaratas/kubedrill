source /questions/_shared/exam.sh
run "The number is correct" '[ "$(tr -d "[:space:]" < /course/nodes-27/pods)" = "$(kubectl get node cka-worker -o jsonpath={.status.allocatable.pods})" ]'
