source /questions/_shared/learn.sh
check "MODE is production" is drcog16 configmap/app-env '{.data.MODE}' 'production'
