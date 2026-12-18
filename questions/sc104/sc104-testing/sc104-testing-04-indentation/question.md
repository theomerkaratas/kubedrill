# A chart that renders invalid YAML

The chart in `/course/sc104/testing/4/hello` fails to render since someone added resource limits to `values.yaml` and to the Deployment template. Fix the template, keeping the limits configurable.

<details>
<summary>Hint</summary>

`helm template web <chart> --debug`. How deep must the content of `resources:` be indented?

</details>

<details>
<summary>Show solution</summary>

```bash
f=/course/sc104/testing/4/hello/templates/deployment.yaml
t=$(cat $f)
printf '%s\n' "${t/nindent 4/nindent 12}" > $f
```

</details>
