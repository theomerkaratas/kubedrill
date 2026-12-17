# Change the tag, keep the replicas

Release `app` is installed in Namespace `hz57` from the chart in `/course/hz57/chart`. It was installed with `replicas=2`. Upgrade it to image tag `1.26-alpine` and **keep the 2 replicas**.

<details>
<summary>Hint 1</summary>

`--reuse-values --set image.tag=...`

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade app /course/hz57/chart -n hz57 --reuse-values --set image.tag=1.26-alpine
```

Always run `helm get values app` before an upgrade, so you know what you could lose.

</details>
