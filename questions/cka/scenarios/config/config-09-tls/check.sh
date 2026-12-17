source /questions/_shared/learn.sh
check "Secret site-tls is of type kubernetes.io/tls" is cf09 secret/site-tls '{.type}' kubernetes.io/tls
