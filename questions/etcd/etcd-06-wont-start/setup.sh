source /questions/_shared/etcd.sh
new_etcd_lab
lab put /app/status healthy
cp_run "systemctl stop etcd-lab
  sed -i -e 's|--listen-client-urls=http://127.0.0.1:23790|--listen-client-urls=http://127.0.0.1:23709|' -e 's|--advertise-client-urls|--advertize-client-urls|' /etc/systemd/system/etcd-lab.service
  systemctl daemon-reload
  systemctl start --no-block etcd-lab"
