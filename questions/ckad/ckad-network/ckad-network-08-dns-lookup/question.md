# Resolve a Service by name

Service `store` exists in Namespace `ckad-dns-lookup`. Start a temporary Pod (`busybox:1.36`) and use DNS (for example `nslookup`) to resolve `store.ckad-dns-lookup.svc.cluster.local`. Write the IP address you get into `/course/ckad/dns-lookup/ip.txt`.

<details>
<summary>Hint 1</summary>

`kubectl run dnscheck --image=busybox:1.36 --restart=Never --rm -i -q -- nslookup <name>`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-dns-lookup run dnscheck --image=busybox:1.36 --restart=Never --rm -i -q -- nslookup store.ckad-dns-lookup.svc.cluster.local \
  | awk '/^Name:/{f=1} f && /^Address/{print $NF; exit}' > /course/ckad/dns-lookup/ip.txt
cat /course/ckad/dns-lookup/ip.txt
```

The same name resolves from other Namespaces, but there the short name `store` does not: use `store.ckad-dns-lookup`.

</details>
