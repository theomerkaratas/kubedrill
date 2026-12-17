source /questions/_shared/learn.sh
check "REGION is eu" is drcog20 configmap/geo-env '{.data.REGION}' 'eu'
