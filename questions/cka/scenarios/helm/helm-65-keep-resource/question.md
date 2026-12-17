# Uninstall, but keep the ConfigMap

Release `app` is installed in Namespace `hz65` from the chart in `/course/hz65/chart`. Remove the release, but the ConfigMap `app-hello` must **survive**. Do it with the resource policy annotation in the chart.

<details>
<summary>Hint 1</summary>

Add the annotation to the template, `helm upgrade`, then `helm uninstall`.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i '/^  name:/a\  annotations:\n    helm.sh/resource-policy: keep' /course/hz65/chart/templates/configmap.yaml
helm upgrade app /course/hz65/chart -n hz65
helm uninstall app -n hz65 --wait
```

Without the upgrade in the middle Helm would never have seen the annotation.

</details>
