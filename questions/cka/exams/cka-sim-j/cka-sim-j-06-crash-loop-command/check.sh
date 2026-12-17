source /questions/_shared/exam.sh
soon "The Pod is ready" '[ "$(kubectl -n j-moss get deploy moss-worker -o jsonpath="{.status.readyReplicas}")" = 1 ]'
run "It stays up without restarts" 'sleep 15; [ "$(kubectl -n j-moss get pods -l app=moss-worker -o jsonpath="{.items[*].status.containerStatuses[0].restartCount}")" = 0 ]'
