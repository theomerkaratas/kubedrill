source /questions/_shared/learn.sh
check "message is welcome" is drhem76 configmap/app-hello '{.data.message}' 'welcome'
