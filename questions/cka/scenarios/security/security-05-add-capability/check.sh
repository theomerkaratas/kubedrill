source /questions/_shared/learn.sh
check "NET_ADMIN is added" is se05 pod/app '{.spec.containers[0].securityContext.capabilities.add[0]}' 'NET_ADMIN'
