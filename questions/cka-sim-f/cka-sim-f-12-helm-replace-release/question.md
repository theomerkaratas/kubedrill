# Validate a chart and switch releases

Release `landing-v1` is deployed with Helm in Namespace `f-landing`. A new version of the application is provided as a chart in `/course/sim-f/12/new-version`.

1. Validate the new chart. It has a small mistake: fix it
2. Install it as release `landing-v2` in the same Namespace
3. Once the new release is deployed, uninstall `landing-v1`

<details>
<summary>Hint</summary>

`helm lint <dir>` tells you what is wrong.

</details>

<details>
<summary>Show solution</summary>

```bash
d=/course/sim-f/12/new-version
helm lint $d || echo 'version: 2.0.0' >> $d/Chart.yaml
helm lint $d
helm install landing-v2 $d -n f-landing
helm uninstall landing-v1 -n f-landing
```

</details>
