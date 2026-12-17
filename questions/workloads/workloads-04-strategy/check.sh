source /questions/_shared/learn.sh
check "maxUnavailable is 0" is wl04 deployment/web '{.spec.strategy.rollingUpdate.maxUnavailable}' 0
check "maxSurge is 1" is wl04 deployment/web '{.spec.strategy.rollingUpdate.maxSurge}' 1
