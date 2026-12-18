# Route a host and two paths with an Ingress

Services `web` (port 80) and `api` (port 8080) exist in Namespace `ckad-ingress-create`. Create an Ingress `main` in that Namespace with the ingress class `nginx` and the host `shop.example.com`:

- path `/web` (type `Prefix`) goes to Service `web`, port 80
- path `/api` (type `Prefix`) goes to Service `api`, port 8080

<details>
<summary>Hint 1</summary>

`kubectl create ingress --help` shows the `--rule` syntax. A trailing `*` in the path means `Prefix`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-ingress-create create ingress main --class=nginx \
  --rule="shop.example.com/web*=web:80" \
  --rule="shop.example.com/api*=api:8080"
```

</details>
