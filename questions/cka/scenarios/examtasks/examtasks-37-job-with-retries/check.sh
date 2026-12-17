source /questions/_shared/exam.sh
eq "completions 4" examtasks-37 job/batch-run '{.spec.completions}' 4
eq "parallelism 2" examtasks-37 job/batch-run '{.spec.parallelism}' 2
eq "backoffLimit 3" examtasks-37 job/batch-run '{.spec.backoffLimit}' 3
soon "4 runs succeeded" '[ "$(kubectl -n examtasks-37 get job batch-run -o jsonpath="{.status.succeeded}")" = 4 ]'
