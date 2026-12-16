source /questions/_shared/etcd.sh
works() {
  cp_run 'test -x /course/etcd4/backup.sh || exit 1
    rm -f /course/etcd4/backups/latest.db
    env -i PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin /course/etcd4/backup.sh || exit 1
    etcdutl snapshot status /course/etcd4/backups/latest.db'
}
check "backup.sh exists and is executable" cp_run 'test -x /course/etcd4/backup.sh'
check "Running backup.sh in a clean environment creates a valid backups/latest.db" works
