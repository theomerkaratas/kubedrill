# The chart does not render

A small chart is in `/course/hz56/chart`. Installing it fails. Fix the chart, then install it as release `app` in Namespace `hz56`.

<details>
<summary>Hint 1</summary>

Run `helm template` and read the file name in the error.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's/.Values.message | quoet/.Values.message | quote/' /course/hz56/chart/templates/configmap.yaml
helm install app /course/hz56/chart -n hz56
```

The function was called `quoet`. `helm lint` would have found it as well.

</details>
