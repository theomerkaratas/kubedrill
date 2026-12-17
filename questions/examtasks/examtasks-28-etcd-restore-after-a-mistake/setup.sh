source /questions/_shared/exam.sh
fresh_dir /course/examtasks/28
source /questions/_shared/etcd.sh
new_etcd_lab
lab put /shop/orders 1287
lab put /shop/currency EUR
lab snapshot save /course/examtasks/28/before.db
lab del /shop/ --prefix
