source /questions/_shared/learn.sh
check "message is launch" is drhem80 configmap/app-hello '{.data.message}' 'launch'
