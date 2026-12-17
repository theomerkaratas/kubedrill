source /questions/_shared/exam.sh
soon "Job report-now succeeded" '[ "$(kubectl -n hardtasks-35 get job report-now -o jsonpath="{.status.succeeded}")" = 1 ]'
run "The output is saved" 'grep -q "revenue ok: 4812" /course/hardtasks/35/report.txt'
