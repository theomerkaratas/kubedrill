source /questions/_shared/exam.sh
soon "time-keeper is running" '[ "$(kubectl -n k-clock get pod time-keeper -o jsonpath="{.status.containerStatuses[0].ready}")" = true ]'
soon "It keeps writing the time" 'a=$(kubectl -n k-clock exec time-keeper -- wc -l /data/time.log | awk "{print \$1}") && sleep 12 && b=$(kubectl -n k-clock exec time-keeper -- wc -l /data/time.log | awk "{print \$1}") && [ "$b" -gt "$a" ]'
