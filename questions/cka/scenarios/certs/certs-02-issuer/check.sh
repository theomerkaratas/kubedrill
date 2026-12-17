source /questions/_shared/learn.sh
check "issuer.txt has the issuing CA" file_is /course/ct02/issuer.txt 'etcd-ca'
