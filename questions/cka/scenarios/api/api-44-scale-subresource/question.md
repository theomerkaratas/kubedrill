# Scale through the API

Set Deployment `api` in `api-44` to `3` replicas using `kubectl patch` on its **scale subresource**.

<details>
<summary>Hint</summary>

`kubectl patch --subresource=scale`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n api-44 patch deploy api --subresource=scale -p '{"spec":{"replicas":3}}'
```

</details>
