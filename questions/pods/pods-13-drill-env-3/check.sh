source /questions/_shared/learn.sh
check "STAGE is test" is drpos13 pod/job '{.spec.containers[0].env[0].value}' 'test'
