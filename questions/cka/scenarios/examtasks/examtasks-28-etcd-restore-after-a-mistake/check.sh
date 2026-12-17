source /questions/_shared/exam.sh
source /questions/_shared/etcd.sh
check "etcd-lab is running" running
run "It uses the restored directory" 'grep -q -- "--data-dir=/var/lib/etcd-lab-restored" /etc/systemd/system/etcd-lab.service'
check "/shop/orders is back" key_is /shop/orders 1287
check "/shop/currency is back" key_is /shop/currency EUR
