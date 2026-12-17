source /questions/_shared/exam.sh
eq "6 completions" wx-etl job/import '{.spec.completions}' 6
eq "Parallelism 3" wx-etl job/import '{.spec.parallelism}' 3
eq "Backoff limit 2" wx-etl job/import '{.spec.backoffLimit}' 2
eq "All runs succeeded" wx-etl job/import '{.status.succeeded}' 6
