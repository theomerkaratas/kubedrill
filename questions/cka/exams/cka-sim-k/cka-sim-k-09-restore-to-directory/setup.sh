source /questions/_shared/exam.sh
source /questions/_shared/etcd.sh
fresh_dir /course/sim-k/9
new_etcd_lab
lab put /drill/marker restored-fine
lab snapshot save /tmp/kubedrill-k9.db
cp_run 'mv /tmp/kubedrill-k9.db /course/sim-k/9/backup.db'
remove_etcd_lab
