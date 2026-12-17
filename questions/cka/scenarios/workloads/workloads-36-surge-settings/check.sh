source /questions/_shared/exam.sh
eq "maxUnavailable 0" workloads-36 deploy/web '{.spec.strategy.rollingUpdate.maxUnavailable}' 0
eq "maxSurge 1" workloads-36 deploy/web '{.spec.strategy.rollingUpdate.maxSurge}' 1
