# One host, TLS and two backends

Services `docs-site` (port 80) and `docs-api` (port 8080) exist in Namespace `f-docs`, together with TLS Secret `docs-tls`. An IngressClass `nginx` exists; no controller runs, so the object is checked.

Create Ingress `docs` in that Namespace, class `nginx`, for host `docs.kubedrill.localhost`:

- TLS for that host with Secret `docs-tls`
- paths starting with `/api` go to `docs-api` on port `8080`
- everything else goes to `docs-site` on port `80`

<details>
<summary>Hint</summary>

`kubectl create ingress --help` has an example with TLS and several rules. `*` after a path makes it a Prefix.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n f-docs create ingress docs --class=nginx \
  --rule='docs.kubedrill.localhost/api*=docs-api:8080,tls=docs-tls' \
  --rule='docs.kubedrill.localhost/*=docs-site:80,tls=docs-tls'
```

</details>
