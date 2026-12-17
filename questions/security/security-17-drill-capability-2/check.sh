source /questions/_shared/learn.sh
check "SYS_TIME is added" is drsey17 pod/app '{.spec.containers[0].securityContext.capabilities.add[0]}' 'SYS_TIME'
