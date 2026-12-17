# Install with a values file and an override

Install the chart at `/course/helm-91/chart` as Release `storefront` in Namespace `hx-shop`. Use the values file `/course/helm-91/prod.yaml`, but `replicas` must be `2` regardless of what the file says.

<details>
<summary>Hint</summary>

`--set` wins over `-f`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install storefront /course/helm-91/chart -n hx-shop -f /course/helm-91/prod.yaml --set replicas=2
```

</details>
