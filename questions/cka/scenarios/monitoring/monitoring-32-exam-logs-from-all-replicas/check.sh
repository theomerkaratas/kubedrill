source /questions/_shared/exam.sh
run "Lines from 3 different Pods" '[ "$(grep -o "pod/beacon-[^/]*" /course/monitoring-32/all.log | sort -u | wc -l)" = 3 ]'
