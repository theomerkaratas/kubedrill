# Is etcd healthy?

Run `etcdctl endpoint health` inside Pod `etcd-cka-control-plane` and save the output to `/course/et14/health.txt`.

<details>
<summary>Hint 1</summary>

Pass `--cacert`, `--cert` and `--key` from `/etc/kubernetes/pki/etcd/`, and redirect with `> file 2>&1`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system exec etcd-cka-control-plane -- etcdctl --cacert=/etc/kubernetes/pki/etcd/ca.crt --cert=/etc/kubernetes/pki/etcd/server.crt --key=/etc/kubernetes/pki/etcd/server.key endpoint health > /course/et14/health.txt 2>&1
```

Without the three certificate flags the command hangs or is refused, because etcd requires mutual TLS.

</details>
