# Say why you deployed

Annotate Deployment `web` in Namespace `wl12` so that its change cause reads `initial release`.

<details>
<summary>Hint 1</summary>

`kubectl annotate`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wl12 annotate deploy web kubernetes.io/change-cause='initial release'
```

Six months later this column is the difference between guessing and knowing which revision to roll back to.

</details>
