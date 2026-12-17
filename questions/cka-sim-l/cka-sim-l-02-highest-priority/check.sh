source /questions/_shared/exam.sh
run "The highest user-defined value is saved" 'want=$(kubectl get priorityclass --no-headers -o custom-columns=N:.metadata.name,V:.value | grep -v "^system-" | awk "{print \$2}" | sort -n | tail -1); [ "$(xargs < /course/sim-l/2/highest.txt)" = "$want" ]'
