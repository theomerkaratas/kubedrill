# Back up the etcd of the cluster

On the control plane (`etcdctl` and `etcdutl` are installed):

1. Save a snapshot of the cluster's etcd to `/course/examtasks/27/cluster.db`
2. Write the status of that snapshot, as a table, into `/course/examtasks/27/status`
3. Write the data directory that etcd uses into `/course/examtasks/27/data-dir`

<details>
<summary>Hint</summary>

`grep -E "file|data-dir" /etc/kubernetes/manifests/etcd.yaml`. `etcdutl snapshot status <file> -w table`.

</details>

<details>
<summary>Show solution</summary>

```bash
ETCDCTL_API=3 etcdctl --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key \
  snapshot save /course/examtasks/27/cluster.db
etcdutl snapshot status /course/examtasks/27/cluster.db -w table > /course/examtasks/27/status
echo /var/lib/etcd > /course/examtasks/27/data-dir
```

</details>
