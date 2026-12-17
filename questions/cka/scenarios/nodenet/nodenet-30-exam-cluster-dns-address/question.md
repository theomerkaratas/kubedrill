# Cluster DNS address

Write the nameserver IP that an ordinary Pod of this cluster gets in its `/etc/resolv.conf` to `/course/nodenet-30/nameserver`.

<details>
<summary>Hint</summary>

It is the ClusterIP of a Service in `kube-system`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system get svc kube-dns -o jsonpath='{.spec.clusterIP}' > /course/nodenet-30/nameserver
```

</details>
