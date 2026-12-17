source /questions/_shared/learn.sh
check "REGION is eu-west" is kz61 configmap/settings '{.data.REGION}' 'eu-west'
check "WORKERS is 4" is kz61 configmap/settings '{.data.WORKERS}' '4'
