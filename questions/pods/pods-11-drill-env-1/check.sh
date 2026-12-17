source /questions/_shared/learn.sh
check "COLOR is blue" is drpos11 pod/web '{.spec.containers[0].env[0].value}' 'blue'
