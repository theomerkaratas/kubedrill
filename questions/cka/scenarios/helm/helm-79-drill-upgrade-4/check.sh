source /questions/_shared/learn.sh
check "message is beta" is drhem79 configmap/app-hello '{.data.message}' 'beta'
