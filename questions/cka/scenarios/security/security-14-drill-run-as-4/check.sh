source /questions/_shared/learn.sh
check "runAsUser is 4004" is drsey14 pod/app '{.spec.containers[0].securityContext.runAsUser}' '4004'
