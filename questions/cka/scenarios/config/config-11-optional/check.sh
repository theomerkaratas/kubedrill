source /questions/_shared/learn.sh
check "The reference is optional" is cf11 pod/app '{.spec.containers[0].envFrom[0].configMapRef.optional}' 'true'
check "The Pod is running" is cf11 pod/app '{.status.phase}' 'Running'
