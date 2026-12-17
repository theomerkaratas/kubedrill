source /questions/_shared/learn.sh
check "RETRIES is 5" is drpos15 pod/bot '{.spec.containers[0].env[0].value}' '5'
