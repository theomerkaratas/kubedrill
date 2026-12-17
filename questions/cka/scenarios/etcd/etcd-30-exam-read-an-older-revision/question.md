# Read an older revision

This task uses `etcd-lab`, a separate etcd on the control plane at `http://127.0.0.1:23790` (no certificates). The etcd of the cluster is not touched.

The key `/feature/limit` was overwritten by mistake. etcd still has the history. Find the value it had **first**, and set the key back to it.

<details>
<summary>Hint</summary>

`etcdctl get --rev=N`

</details>

<details>
<summary>Show solution</summary>

```bash
etcdctl --endpoints=http://127.0.0.1:23790 get /feature/limit --rev=2
etcdctl --endpoints=http://127.0.0.1:23790 put /feature/limit $(etcdctl --endpoints=http://127.0.0.1:23790 get /feature/limit --rev=2 --print-value-only)
```

</details>
