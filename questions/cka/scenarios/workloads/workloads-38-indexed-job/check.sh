source /questions/_shared/exam.sh
eq "Indexed" workloads-38 job/shards '{.spec.completionMode}' Indexed
soon "All three indexes completed" '[ "$(kubectl -n workloads-38 get job shards -o jsonpath="{.status.completedIndexes}")" = "0-2" ]'
