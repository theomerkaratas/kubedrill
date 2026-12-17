source /questions/_shared/learn.sh
check "message is closed" is drhem78 configmap/app-hello '{.data.message}' 'closed'
