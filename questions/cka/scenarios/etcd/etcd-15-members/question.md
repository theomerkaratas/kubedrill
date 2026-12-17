# Who is in the etcd cluster?

Save the etcd member list to `/course/et15/members.txt`, using etcdctl inside Pod `etcd-cka-control-plane`.

<details>
<summary>Hint 1</summary>

Same certificate flags as for any other etcdctl command, then `member list`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system exec etcd-cka-control-plane -- etcdctl --cacert=/etc/kubernetes/pki/etcd/ca.crt --cert=/etc/kubernetes/pki/etcd/server.crt --key=/etc/kubernetes/pki/etcd/server.key member list > /course/et15/members.txt
```

One control plane node, so one member. A production cluster has 3 or 5.

</details>
