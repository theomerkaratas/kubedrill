# Where do Pods send DNS queries?

Write the ClusterIP that Pods use as their nameserver to `/course/nodenet/34/dns.txt`.

<details>
<summary>Hint</summary>

`kubectl -n kube-system get svc`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system get svc kube-dns -o jsonpath='{.spec.clusterIP}' > /course/nodenet/34/dns.txt
```

</details>
