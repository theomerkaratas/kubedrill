source /questions/_shared/learn.sh
check "runAsUser is 2002" is drsey12 pod/app '{.spec.containers[0].securityContext.runAsUser}' '2002'
