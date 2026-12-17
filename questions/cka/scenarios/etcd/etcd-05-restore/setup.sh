source /questions/_shared/etcd.sh
new_etcd_lab
cp_run 'rm -rf /course/etcd5 && mkdir -p /course/etcd5'
lab put /shop/orders 1842
lab put /shop/currency EUR
lab snapshot save /course/etcd5/backup.db
lab del /shop --prefix
