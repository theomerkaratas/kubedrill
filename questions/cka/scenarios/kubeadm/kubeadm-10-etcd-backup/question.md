# Back up etcd before the upgrade

The cluster will be upgraded tonight. Before that, you need a backup of etcd, and proof that the backup can be restored. `etcdctl` and `etcdutl` are installed on the control plane.

1. Save a snapshot of etcd to `/course/kubeadm-10/etcd-snapshot.db`
2. Save the status of the snapshot, as a table, to `/course/kubeadm-10/status.txt`
3. Restore the snapshot into the **new** data directory `/var/lib/etcd-restore`

> Do not switch the running etcd over to the restored directory.

<details>
<summary>Hint 1</summary>

Saving needs to talk to the running etcd, so it needs an endpoint and certificates. All of them are written in etcd's static Pod manifest.

</details>

<details>
<summary>Hint 2</summary>

`etcdctl snapshot save <file> --endpoints=... --cacert=... --cert=... --key=...`, then `etcdutl snapshot status <file> -w table` and `etcdutl snapshot restore <file> --data-dir ...`

</details>

<details>
<summary>Show solution</summary>

```bash
# Endpoint and certificate paths are all in the static Pod manifest
grep -E 'listen-client-urls|cert-file|key-file|trusted-ca-file' /etc/kubernetes/manifests/etcd.yaml

cd /course/kubeadm-10
etcdctl snapshot save etcd-snapshot.db \
  --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key

etcdutl snapshot status etcd-snapshot.db -w table | tee status.txt

etcdutl snapshot restore etcd-snapshot.db --data-dir /var/lib/etcd-restore
ls /var/lib/etcd-restore/member
```

Saving talks to the running etcd and needs the certificates. `status` and `restore` only work on the file and need neither. To really switch over, you would change the `hostPath` of the `etcd-data` volume in `/etc/kubernetes/manifests/etcd.yaml` to the new directory.

</details>
