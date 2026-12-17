# Upgrade and keep existing values

Release `portal` in Namespace `hx-crm` was installed with custom values. Upgrade it from the chart at `/course/helm-82/chart` so that `replicas` becomes `3`. All other values that were set on the release must stay as they are.

<details>
<summary>Hint</summary>

Compare `--reuse-values` with `--reset-values`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade portal /course/helm-82/chart -n hx-crm --reuse-values --set replicas=3
```

</details>
