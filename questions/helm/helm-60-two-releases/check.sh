source /questions/_shared/learn.sh
check "blue says blue" is hz60 configmap/blue-hello '{.data.message}' 'blue'
check "green says green" is hz60 configmap/green-hello '{.data.message}' 'green'
