# Which version answers?

Save the response of the API server's `/version` endpoint to `/course/api/39/version.json`.

<details>
<summary>Hint</summary>

`kubectl get --raw /version`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get --raw /version > /course/api/39/version.json
```

</details>
