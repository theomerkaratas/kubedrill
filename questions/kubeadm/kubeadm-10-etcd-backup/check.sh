check "etcd-snapshot.db is a valid snapshot" on "$CONTROLPLANE" 'etcdutl snapshot status /course/kubeadm-10/etcd-snapshot.db'
check "status.txt contains the status as a table" on "$CONTROLPLANE" 'grep -qi "TOTAL KEYS" /course/kubeadm-10/status.txt && grep -q "+--" /course/kubeadm-10/status.txt'
check "The snapshot is restored into /var/lib/etcd-restore" on "$CONTROLPLANE" 'test -s /var/lib/etcd-restore/member/snap/db'
check "The running etcd still uses its original data directory" on "$CONTROLPLANE" 'test -s /course/kubeadm-10/etcd-snapshot.db && grep -q -- "--data-dir=/var/lib/etcd$" /etc/kubernetes/manifests/etcd.yaml'
