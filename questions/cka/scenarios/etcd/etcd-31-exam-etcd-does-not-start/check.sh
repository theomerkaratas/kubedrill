source /questions/_shared/exam.sh
source /questions/_shared/etcd.sh
check "etcd-lab is running" running
check "The data is still there" key_is /canary alive
