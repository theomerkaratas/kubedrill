source /questions/_shared/etcd.sh
install_etcd_tools
cp_run 'rm -rf /course/etcd4 && mkdir -p /course/etcd4/backups'
