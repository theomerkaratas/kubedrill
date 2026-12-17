# An Ingress for a Service

Deployment `menu-site` in Namespace `l-menu` is exposed by Service `menu-site-svc`. Create Ingress `menu-site-ing` in that Namespace which sends path `/` (pathType `Prefix`) to that Service on port `80`, for any host.

No ingress controller runs in this lab, the object is checked.

<details>
<summary>Hint</summary>

`kubectl create ingress --help`. A `*` at the end of the path gives you `Prefix`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n l-menu create ingress menu-site-ing --rule='/*=menu-site-svc:80'
```

</details>
