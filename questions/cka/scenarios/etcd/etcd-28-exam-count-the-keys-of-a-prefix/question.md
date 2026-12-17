# Count the keys of a prefix

This task uses `etcd-lab`, a separate etcd on the control plane at `http://127.0.0.1:23790` (no certificates). The etcd of the cluster is not touched.

Write the **number** of keys below `/sessions/` to `/course/etcd-28/count`.

<details>
<summary>Hint</summary>

`get --prefix --keys-only`

</details>

<details>
<summary>Show solution</summary>

```bash
etcdctl --endpoints=http://127.0.0.1:23790 get /sessions/ --prefix --keys-only | grep -c . > /course/etcd-28/count
```

</details>
