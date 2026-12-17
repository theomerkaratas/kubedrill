# An Ingress for the storefront

Deployment `storefront` runs in Namespace `g-shop` behind Service `storefront-svc`.

Create Ingress `storefront` in that Namespace:

- IngressClass `nginx`
- host `shop.kubedrill.localhost`
- path `/`, pathType `Prefix`
- backend: the Service, on port `80`

No ingress controller runs in this lab, so the object is checked.

<details>
<summary>Hint</summary>

`kubectl create ingress --help`. A `*` after the path gives you pathType Prefix.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n g-shop create ingress storefront --class=nginx --rule='shop.kubedrill.localhost/*=storefront-svc:80'
```

</details>
