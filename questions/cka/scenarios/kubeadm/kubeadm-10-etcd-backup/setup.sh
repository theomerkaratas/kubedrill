on "$CONTROLPLANE" 'rm -rf /course/kubeadm-10 /var/lib/etcd-restore && mkdir -p /course/kubeadm-10
  pid=$(pgrep -xo etcd)
  for bin in etcdctl etcdutl; do command -v $bin >/dev/null || install -m 755 /proc/$pid/root/usr/local/bin/$bin /usr/local/bin/$bin; done'
