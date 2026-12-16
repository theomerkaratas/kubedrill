source /questions/_shared/etcd.sh
new_etcd_lab
cp_run 'rm -rf /course/etcd9 && mkdir -p /course/etcd9'
lab put /config/license KX7-44Q-PLM
lab snapshot save /course/etcd9/nightly.db
lab del /config/license
lab put /config/last-deploy today
