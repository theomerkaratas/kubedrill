# Export a value to a file

This task uses `etcd-lab`, a separate etcd on the control plane at `http://127.0.0.1:23790` (no certificates). The etcd of the cluster is not touched.

Write the value of `/config/motd`, and nothing else (not the key), to `/course/etcd-35/motd`.

<details>
<summary>Hint</summary>

`--print-value-only`

</details>

<details>
<summary>Show solution</summary>

```bash
etcdctl --endpoints=http://127.0.0.1:23790 get /config/motd --print-value-only > /course/etcd-35/motd
```

</details>
