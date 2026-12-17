source /questions/_shared/learn.sh
check "min is 3" is draug12 hpa/api '{.spec.minReplicas}' '3'
check "max is 8" is draug12 hpa/api '{.spec.maxReplicas}' '8'
