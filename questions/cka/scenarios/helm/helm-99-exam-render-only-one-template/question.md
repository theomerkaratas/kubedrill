# Render only one template

The team wants to review only the ConfigMap the chart at `/course/helm-99/chart` produces for Release `audit` with `message=review-me`. Write **only that template's output** to `/course/helm-99/configmap.yaml`.

<details>
<summary>Hint</summary>

`helm template --show-only`

</details>

<details>
<summary>Show solution</summary>

```bash
helm template audit /course/helm-99/chart --set message=review-me --show-only templates/configmap.yaml > /course/helm-99/configmap.yaml
```

</details>
