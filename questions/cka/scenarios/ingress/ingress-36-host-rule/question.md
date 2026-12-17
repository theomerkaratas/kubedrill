# One host, one Service

Create Ingress `blog` in `ingress-36` sending `blog.kubedrill.local`, path `/` (Prefix), to Service `blog` port `80`. Only the object is checked.

<details>
<summary>Hint</summary>

`--rule="host/*=svc:port"`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ingress-36 create ingress blog --rule='blog.kubedrill.local/*=blog:80'
```

</details>
