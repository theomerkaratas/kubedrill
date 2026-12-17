# Back up the live etcd

Take a snapshot of the running etcd of this cluster and save it as `/course/etcd/37/live.db`. `etcdctl` and `etcdutl` are installed on the control plane.

<details>
<summary>Hint</summary>

`--cacert`, `--cert`, `--key` from `/etc/kubernetes/pki/etcd/`

</details>

<details>
<summary>Show solution</summary>

```bash
etcdctl --endpoints=https://127.0.0.1:2379 --cacert=/etc/kubernetes/pki/etcd/ca.crt --cert=/etc/kubernetes/pki/etcd/server.crt --key=/etc/kubernetes/pki/etcd/server.key snapshot save /course/etcd/37/live.db
```

</details>
