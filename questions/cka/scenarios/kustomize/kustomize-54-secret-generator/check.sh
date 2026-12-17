source /questions/_shared/learn.sh
check "Secret db has user=admin" is kx54 secret/db '{.data.user}' 'YWRtaW4='
