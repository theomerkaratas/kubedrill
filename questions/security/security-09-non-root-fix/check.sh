source /questions/_shared/learn.sh
check "runAsNonRoot is still on" is se09 pod/app '{.spec.securityContext.runAsNonRoot}' 'true'
check "The Pod is running" is se09 pod/app '{.status.phase}' 'Running'
