source /questions/_shared/etcd.sh
check "etcd-lab is running" running
check "It uses the data directory /srv/etcd-lab-data" cp_run 'tr "\0" " " < /proc/$(systemctl show -p MainPID --value etcd-lab)/cmdline | grep -q -- "--data-dir=/srv/etcd-lab-data "'
check "Key /inventory/servers is intact" key_is /inventory/servers 42
