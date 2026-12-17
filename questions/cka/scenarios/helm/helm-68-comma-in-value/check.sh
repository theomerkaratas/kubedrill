source /questions/_shared/learn.sh
check "The message is red,green,blue" is hz68 configmap/app-hello '{.data.message}' 'red,green,blue'
