source /questions/_shared/learn.sh
check "min is 2" is draug14 hpa/search '{.spec.minReplicas}' '2'
check "max is 10" is draug14 hpa/search '{.spec.maxReplicas}' '10'
