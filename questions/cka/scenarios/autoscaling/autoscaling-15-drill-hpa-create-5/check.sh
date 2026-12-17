source /questions/_shared/learn.sh
check "min is 4" is draug15 hpa/auth '{.spec.minReplicas}' '4'
check "max is 6" is draug15 hpa/auth '{.spec.maxReplicas}' '6'
