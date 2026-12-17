# Make your own hole in a template

The ConfigMap template of the chart in `/course/h45/chart` should get a new key.

1. Edit `templates/configmap.yaml` and add a key `owner` under `data`
2. Its value must come from the chart value `owner`, and be `nobody` when that value is not set
3. Check both cases with `helm template`: without anything, and with `--set owner=alice`
4. Install the chart as release `card` in Namespace `h45`, **without** setting `owner`

<details>
<summary>Hint 1</summary>

Copy the shape of the `message` line which is already there.

</details>

<details>
<summary>Hint 2</summary>

`owner: {{ .Values.owner | default "nobody" | quote }}`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/h45
echo '  owner: {{ .Values.owner | default "nobody" | quote }}' >> chart/templates/configmap.yaml

helm template card ./chart | grep owner
helm template card ./chart --set owner=alice | grep owner

helm install card ./chart -n h45
```

Without a value, `default` supplies `nobody`. With `--set owner=alice`, the value exists and `default` steps aside.

</details>
