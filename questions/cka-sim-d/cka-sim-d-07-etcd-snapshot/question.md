# Snapshot the cluster state

Maintenance on the control plane is planned for tonight. Save a snapshot of the cluster's etcd to `/course/sim-d/7/before-maintenance.db`.

`etcdctl` is installed on the control plane.

<details>
<summary>Hint</summary>

The certificate paths are flags in `/etc/kubernetes/manifests/etcd.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
ETCDCTL_API=3 etcdctl --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt --cert=/etc/kubernetes/pki/etcd/server.crt --key=/etc/kubernetes/pki/etcd/server.key \
  snapshot save /course/sim-d/7/before-maintenance.db
```

</details>
