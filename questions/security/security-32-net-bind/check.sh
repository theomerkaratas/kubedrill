source /questions/_shared/exam.sh
eq "All dropped" security-32 pod/minimal '{.spec.containers[0].securityContext.capabilities.drop[*]}' ALL
eq "One added" security-32 pod/minimal '{.spec.containers[0].securityContext.capabilities.add[*]}' NET_BIND_SERVICE
