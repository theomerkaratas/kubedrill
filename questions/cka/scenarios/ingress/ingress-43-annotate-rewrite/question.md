# A controller-specific option

Add the annotation `nginx.ingress.kubernetes.io/rewrite-target` with value `/` to Ingress `docs` in `ingress-43`. Only the object is checked.

<details>
<summary>Hint</summary>

`kubectl annotate`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ingress-43 annotate ingress docs nginx.ingress.kubernetes.io/rewrite-target=/
```

</details>
