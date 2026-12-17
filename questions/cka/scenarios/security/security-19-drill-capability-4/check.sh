source /questions/_shared/learn.sh
check "SYS_PTRACE is added" is drsey19 pod/app '{.spec.containers[0].securityContext.capabilities.add[0]}' 'SYS_PTRACE'
