# Controller-specific behaviour

Ingress `legacy` in Namespace `ig08` is served by ingress-nginx. The app behind it only knows the path `/`. Add the annotation that makes ingress-nginx **rewrite the target to `/`**.

<details>
<summary>Hint 1</summary>

`kubectl annotate` works on any object.

</details>

<details>
<summary>Hint 2</summary>

`nginx.ingress.kubernetes.io/rewrite-target=/`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig08 annotate ingress legacy nginx.ingress.kubernetes.io/rewrite-target=/
```

A different controller would ignore this annotation completely.

</details>
