source /questions/_shared/learn.sh
check "runAsUser is 5005" is drsey15 pod/app '{.spec.containers[0].securityContext.runAsUser}' '5005'
