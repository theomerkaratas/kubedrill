# Render a single template

Render only the ConfigMap template of the chart in `/course/sc104/testing/6/hello` for a release named `demo` with `message=hi`, and write the result to `/course/sc104/testing/6/configmap.yaml`. Do not edit the chart.

<details>
<summary>Hint</summary>

The template is `templates/configmap.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm template demo /course/sc104/testing/6/hello --set message=hi --show-only templates/configmap.yaml > /course/sc104/testing/6/configmap.yaml
cat /course/sc104/testing/6/configmap.yaml
```

</details>
