# Ask the API directly

Fetch Namespace `api-36` through `kubectl get --raw` and save the JSON to `/course/api/36/ns.json`.

<details>
<summary>Hint</summary>

Core objects live under `/api/v1/`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get --raw /api/v1/namespaces/api-36 > /course/api/36/ns.json
```

</details>
