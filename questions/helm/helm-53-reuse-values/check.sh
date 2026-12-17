source /questions/_shared/learn.sh
check "2 replicas" is hx53 deployment/app-hello '{.spec.replicas}' '2'
check "The message survived" is hx53 configmap/app-hello '{.data.message}' 'keep-me'
