# Is etcd healthy?

Check the health of this cluster's etcd endpoint and save the complete output (it is printed to stdout or stderr) to `/course/etcd/41/health.txt`.

<details>
<summary>Hint</summary>

`etcdctl endpoint health`, and `2>&1`

</details>

<details>
<summary>Show solution</summary>

```bash
etcdctl --endpoints=https://127.0.0.1:2379 --cacert=/etc/kubernetes/pki/etcd/ca.crt --cert=/etc/kubernetes/pki/etcd/server.crt --key=/etc/kubernetes/pki/etcd/server.key endpoint health > /course/etcd/41/health.txt 2>&1
```

</details>
