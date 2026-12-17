source /questions/_shared/learn.sh
check "IPC_LOCK is added" is drsey20 pod/app '{.spec.containers[0].securityContext.capabilities.add[0]}' 'IPC_LOCK'
