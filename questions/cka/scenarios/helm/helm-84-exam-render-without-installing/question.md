# Render without installing

Render the chart at `/course/helm-84/chart` as it would be installed for Release `preview` in Namespace `hx-render` with `replicas=4`. Write the manifests to `/course/helm-84/rendered.yaml`. **Do not install anything.**

<details>
<summary>Hint</summary>

There is a helm command that only renders templates.

</details>

<details>
<summary>Show solution</summary>

```bash
helm template preview /course/helm-84/chart -n hx-render --set replicas=4 > /course/helm-84/rendered.yaml
```

</details>
