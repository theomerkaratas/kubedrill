# Would the API accept it?

Check `/course/api/41/pod.yaml` against the API server **without creating the Pod**, and save the output to `/course/api/41/result.txt`.

<details>
<summary>Hint</summary>

`kubectl apply --dry-run=server`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f /course/api/41/pod.yaml --dry-run=server > /course/api/41/result.txt
```

</details>
