# Too strict for this app

Namespace `admission-33` enforces `restricted`, and the team's nginx cannot run there. It has been agreed to enforce `baseline` instead. Change the Namespace and run Pod `web` (image `nginx:1.27-alpine`) in it.

<details>
<summary>Hint</summary>

`kubectl label --overwrite`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label namespace admission-33 pod-security.kubernetes.io/enforce=baseline --overwrite
kubectl -n admission-33 run web --image=nginx:1.27-alpine
```

</details>
