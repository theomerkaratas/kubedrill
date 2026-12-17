source /questions/_shared/learn.sh
check "message is maintenance" is drhem77 configmap/app-hello '{.data.message}' 'maintenance'
