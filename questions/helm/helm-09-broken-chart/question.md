# Fix and install an internal chart

A developer wrote a small chart at `/course/9/inventory` and says: *"It worked before I cleaned it up, now Helm refuses it. Can you get it running?"*

1. Find and fix all errors in the chart. There is more than one
2. The application must use image `nginx:1.27-alpine` and run `2` replicas by default
3. Install the chart as Release `inventory` in Namespace `warehouse`. The Namespace does not exist yet

<details>
<summary>Hint 1</summary>

Let Helm find the errors for you. Fix one, run it again, repeat.

</details>

<details>
<summary>Hint 2</summary>

`helm lint ./inventory` and `helm template ./inventory`. Look closely at `Chart.yaml`, at the curly braces in the template, and at the spelling of the keys in `values.yaml`.

</details>

<details>
<summary>Show solution</summary>

Let Helm tell you what is wrong, fix one error, and run it again:

```bash
cd /course/9
helm lint ./inventory
```

The three errors:

1. `Chart.yaml` has no `version` field
2. `templates/deployment.yaml` has a `{{` closed with a single `}`
3. `values.yaml` has the key `tagg` instead of `tag`

```bash
echo 'version: 0.1.0' >> inventory/Chart.yaml
sed -i 's|{{ .Values.replicaCount }$|{{ .Values.replicaCount }}|' inventory/templates/deployment.yaml
sed -i 's|tagg:|tag:|' inventory/values.yaml

helm lint ./inventory
helm template inventory ./inventory
helm install inventory ./inventory -n warehouse --create-namespace
kubectl -n warehouse get deploy
```

</details>
