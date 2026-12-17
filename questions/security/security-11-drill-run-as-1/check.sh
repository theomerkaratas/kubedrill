source /questions/_shared/learn.sh
check "runAsUser is 1001" is drsey11 pod/app '{.spec.containers[0].securityContext.runAsUser}' '1001'
