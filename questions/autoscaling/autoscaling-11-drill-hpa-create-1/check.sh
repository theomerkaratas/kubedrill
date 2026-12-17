source /questions/_shared/learn.sh
check "min is 2" is draug11 hpa/web '{.spec.minReplicas}' '2'
check "max is 5" is draug11 hpa/web '{.spec.maxReplicas}' '5'
