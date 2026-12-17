source /questions/_shared/etcd.sh
check "etcd-lab is running" running
check "It answers on http://127.0.0.1:23790 and the data is intact" key_is /app/status healthy
check "The data directory is still /var/lib/etcd-lab" cp_run 'grep -q -- "--data-dir=/var/lib/etcd-lab " /etc/systemd/system/etcd-lab.service'
