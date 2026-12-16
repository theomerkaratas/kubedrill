source /questions/_shared/learn.sh
check "Token mounting is off" is rb13 pod/app '{.spec.automountServiceAccountToken}' 'false'
