source /questions/_shared/learn.sh
check "apiserver-issuer.txt names the cluster CA" file_is /course/ka13/apiserver-issuer.txt kubernetes
check "etcd-issuer.txt names the etcd CA" file_is /course/ka13/etcd-issuer.txt etcd-ca
