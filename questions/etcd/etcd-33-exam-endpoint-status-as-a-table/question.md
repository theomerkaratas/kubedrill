# Endpoint status as a table

This task uses `etcd-lab`, a separate etcd on the control plane at `http://127.0.0.1:23790` (no certificates). The etcd of the cluster is not touched.

Write the endpoint status of this etcd, **formatted as a table**, to `/course/etcd-33/status`.

<details>
<summary>Hint</summary>

`etcdctl endpoint status` and `-w`.

</details>

<details>
<summary>Show solution</summary>

```bash
etcdctl --endpoints=http://127.0.0.1:23790 endpoint status -w table > /course/etcd-33/status
```

</details>
