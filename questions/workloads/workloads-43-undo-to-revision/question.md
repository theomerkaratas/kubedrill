# Back to a specific version

Deployment `edge` in `workloads-43` has been updated twice. Bring back the version which ran `nginx:1.25-alpine`.

<details>
<summary>Hint</summary>

`kubectl rollout history deploy edge --revision=N` shows the image of a revision.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n workloads-43 rollout undo deploy edge --to-revision=1
kubectl -n workloads-43 rollout status deploy edge --timeout=240s
```

</details>
