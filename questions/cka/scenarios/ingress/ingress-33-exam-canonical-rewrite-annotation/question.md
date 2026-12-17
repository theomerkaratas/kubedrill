# Canonical rewrite annotation

Ingress `legacy` in Namespace `ix-old` is served by ingress-nginx, and the backend expects requests at `/`. Add the annotation `nginx.ingress.kubernetes.io/rewrite-target` with value `/` to it.

No ingress controller is needed. Only the resource is checked.

<details>
<summary>Hint</summary>

`kubectl annotate`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ix-old annotate ingress legacy nginx.ingress.kubernetes.io/rewrite-target=/
```

</details>
