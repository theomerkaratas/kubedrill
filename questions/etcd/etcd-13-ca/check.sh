source /questions/_shared/learn.sh
check "ca.txt has the client CA path" file_is /course/et13/ca.txt '/etc/kubernetes/pki/etcd/ca.crt'
