source /questions/_shared/learn.sh
check "runAsUser is 3003" is drsey13 pod/app '{.spec.containers[0].securityContext.runAsUser}' '3003'
