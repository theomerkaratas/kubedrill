source /questions/_shared/learn.sh
check "It checks every 5s" is pd09 pod/app '{.spec.containers[0].startupProbe.periodSeconds}' '5'
check "It allows 24 failures" is pd09 pod/app '{.spec.containers[0].startupProbe.failureThreshold}' '24'
