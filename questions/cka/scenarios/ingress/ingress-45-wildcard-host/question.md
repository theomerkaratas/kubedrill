# Every subdomain

Create Ingress `tenants` in `ingress-45` which sends every direct subdomain of `tenants.kubedrill.local` to Service `tenants` port `80`. Only the object is checked.

<details>
<summary>Hint</summary>

Quote the `*` so the shell leaves it alone.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ingress-45 create ingress tenants --rule='*.tenants.kubedrill.local/*=tenants:80'
```

</details>
