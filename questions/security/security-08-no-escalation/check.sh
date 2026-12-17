source /questions/_shared/learn.sh
check "Privilege escalation is off" is se08 pod/app '{.spec.containers[0].securityContext.allowPrivilegeEscalation}' 'false'
