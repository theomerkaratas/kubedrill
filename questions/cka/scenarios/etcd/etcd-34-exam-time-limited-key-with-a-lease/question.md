# Time-limited key with a lease

This task uses `etcd-lab`, a separate etcd on the control plane at `http://127.0.0.1:23790` (no certificates). The etcd of the cluster is not touched.

Create a lease of `3600` seconds and store the key `/locks/deploy` with value `release-42` attached to that lease.

<details>
<summary>Hint</summary>

`etcdctl lease grant`, then `put --lease`.

</details>

<details>
<summary>Show solution</summary>

```bash
id=$(etcdctl --endpoints=http://127.0.0.1:23790 lease grant 3600 | awk '{print $2}')
etcdctl --endpoints=http://127.0.0.1:23790 put /locks/deploy release-42 --lease=$id
```

</details>
