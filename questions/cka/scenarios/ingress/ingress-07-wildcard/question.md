# A wildcard host

Create an Ingress `tenants` in Namespace `ig07` which sends **every direct subdomain** of `customers.example.com` to Service `tenant-app` port `80`, prefix `/`.

<details>
<summary>Hint 1</summary>

The host is `*.customers.example.com`.

</details>

<details>
<summary>Hint 2</summary>

Quote the rule, or the shell will touch the `*`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig07 create ingress tenants --rule='*.customers.example.com/*=tenant-app:80'
```

New customers get a working hostname without anybody editing the Ingress.

</details>
