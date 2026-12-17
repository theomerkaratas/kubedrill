# Server-side apply with a field manager

Apply `/course/api-31/cm.yaml` with **server-side apply**, as field manager `release-bot`.

<details>
<summary>Hint</summary>

`kubectl apply --help | grep -i server-side`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply --server-side --field-manager=release-bot -f /course/api-31/cm.yaml
```

</details>
