source /questions/_shared/learn.sh
check "HOST is postgres" is drcog17 configmap/db-env '{.data.HOST}' 'postgres'
