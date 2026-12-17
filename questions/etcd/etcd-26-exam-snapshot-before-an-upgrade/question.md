# Snapshot before an upgrade

This task uses `etcd-lab`, a separate etcd on the control plane at `http://127.0.0.1:23790` (no certificates). The etcd of the cluster is not touched.

Save a snapshot of it to `/course/etcd-26/pre-upgrade.db`.

<details>
<summary>Hint</summary>

`etcdctl snapshot save`

</details>

<details>
<summary>Show solution</summary>

```bash
etcdctl --endpoints=http://127.0.0.1:23790 snapshot save /course/etcd-26/pre-upgrade.db
```

</details>
