# Readiness of the API server

Save the **verbose** output of the API server's `/readyz` endpoint to `/course/api-27/readyz`.

<details>
<summary>Hint</summary>

`kubectl get --raw`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get --raw '/readyz?verbose' > /course/api-27/readyz
```

</details>
