source /questions/_shared/exam.sh
eq "TTL is 600" workloads-39 job/once '{.spec.ttlSecondsAfterFinished}' 600
