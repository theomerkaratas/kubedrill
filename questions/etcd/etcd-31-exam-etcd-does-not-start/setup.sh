source /questions/_shared/exam.sh
fresh_dir /course/etcd-31
source /questions/_shared/etcd.sh
new_etcd_lab
lab put /canary alive
cp_run "systemctl stop etcd-lab; sed -i 's/--listen-client-urls/--listen-client-urlz/' /etc/systemd/system/etcd-lab.service; systemctl daemon-reload"
