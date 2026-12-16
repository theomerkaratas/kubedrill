source /questions/_shared/learn.sh
check "completions is 3" is wl06 job/report '{.spec.completions}' 3
check "parallelism is 1" is wl06 job/report '{.spec.parallelism}' 1
check "It succeeded 3 times" is wl06 job/report '{.status.succeeded}' 3
