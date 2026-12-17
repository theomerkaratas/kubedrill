# How many Secrets does etcd hold?

Namespace `etcd-45` contains some Secrets. Count how many keys etcd stores under `/registry/secrets/etcd-45/` and write the number to `/course/etcd/45/count.txt`.

<details>
<summary>Hint</summary>

Blank lines are part of the output. `grep -c /registry`

</details>

<details>
<summary>Show solution</summary>

```bash
etcdctl --endpoints=https://127.0.0.1:2379 --cacert=/etc/kubernetes/pki/etcd/ca.crt --cert=/etc/kubernetes/pki/etcd/server.crt --key=/etc/kubernetes/pki/etcd/server.key get /registry/secrets/etcd-45/ --prefix --keys-only | grep -c /registry > /course/etcd/45/count.txt
```

</details>
