source /questions/_shared/learn.sh
check "NET_RAW is added" is drsey18 pod/app '{.spec.containers[0].securityContext.capabilities.add[0]}' 'NET_RAW'
