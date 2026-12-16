source /questions/_shared/etcd.sh
check "etcd-lab is running" running
check "It uses the data directory /var/lib/etcd-lab-restored" cp_run 'tr "\0" " " < /proc/$(systemctl show -p MainPID --value etcd-lab)/cmdline | grep -q -- "--data-dir=/var/lib/etcd-lab-restored "'
check "Key /shop/orders is back" key_is /shop/orders 1842
check "Key /shop/currency is back" key_is /shop/currency EUR
