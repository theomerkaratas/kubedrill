# Who is in the etcd cluster?

Save the member list of this cluster's etcd to `/course/etcd/40/members.txt`.

<details>
<summary>Hint</summary>

Same certificate flags as for a backup.

</details>

<details>
<summary>Show solution</summary>

```bash
etcdctl --endpoints=https://127.0.0.1:2379 --cacert=/etc/kubernetes/pki/etcd/ca.crt --cert=/etc/kubernetes/pki/etcd/server.crt --key=/etc/kubernetes/pki/etcd/server.key member list > /course/etcd/40/members.txt
```

</details>
