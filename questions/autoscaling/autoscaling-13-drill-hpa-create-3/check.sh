source /questions/_shared/learn.sh
check "min is 1" is draug13 hpa/cart '{.spec.minReplicas}' '1'
check "max is 4" is draug13 hpa/cart '{.spec.maxReplicas}' '4'
