source /questions/_shared/learn.sh
check "LEVEL is debug" is drcog19 configmap/log-env '{.data.LEVEL}' 'debug'
