# YAML without typing YAML

Write the manifest of a Pod named `draft` (image `redis:7-alpine`, Namespace `pods-38`) to `/course/pods/38/draft.yaml` **without creating the Pod**.

<details>
<summary>Hint</summary>

`kubectl run ... --dry-run=client -o yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n pods-38 run draft --image=redis:7-alpine --dry-run=client -o yaml > /course/pods/38/draft.yaml
```

</details>
