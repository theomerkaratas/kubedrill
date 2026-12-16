# Call a Service by name

Service `kube-dns` lives in Namespace `kube-system`. Pod `client` lives in Namespace `sv04`.

1. From inside `client`, try `nslookup kube-dns`, and then `nslookup kube-dns.kube-system.svc.cluster.local`. Why does only one work?
2. Write the IP address it resolves to into `/course/sv04/ip.txt`

<details>
<summary>Hint 1</summary>

`kubectl -n sv04 exec client -- nslookup ...`

</details>

<details>
<summary>Hint 2</summary>

You can cross-check with `kubectl -n kube-system get svc kube-dns`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sv04 exec client -- nslookup kube-dns.kube-system.svc.cluster.local
kubectl -n kube-system get svc kube-dns -o jsonpath='{.spec.clusterIP}' > /course/sv04/ip.txt
```

The short name is completed with the Pod's own Namespace first, so `kube-dns` means `kube-dns.sv04`, which doesn't exist. Look at `/etc/resolv.conf` in the Pod to see the search list.

</details>
