# A Pod without a token

Create Pod `static-site` in `rbac-45` (image `nginx:1.27-alpine`) which gets **no** ServiceAccount token mounted.

<details>
<summary>Hint</summary>

`automountServiceAccountToken`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rbac-45 run static-site --image=nginx:1.27-alpine --overrides='{"spec":{"automountServiceAccountToken":false}}'
```

</details>
