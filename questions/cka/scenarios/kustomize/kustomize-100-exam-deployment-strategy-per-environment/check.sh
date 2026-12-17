source /questions/_shared/exam.sh
eq "2 replicas" kx-prod deployment/web '{.spec.replicas}' 2
eq "maxUnavailable 0" kx-prod deployment/web '{.spec.strategy.rollingUpdate.maxUnavailable}' 0
eq "maxSurge 1" kx-prod deployment/web '{.spec.strategy.rollingUpdate.maxSurge}' 1
