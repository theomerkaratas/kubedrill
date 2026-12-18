# Undo a broken release

Someone updated Deployment `api` in Namespace `ckad-rollback` and the new Pods do not start. Roll the Deployment back to the last working revision. Do not edit the image by hand. The rollout must be complete afterwards.

<details>
<summary>Hint 1</summary>

`kubectl -n ckad-rollback rollout history deployment/api` shows what changed.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-rollback rollout history deployment/api
kubectl -n ckad-rollback rollout undo deployment/api
kubectl -n ckad-rollback rollout status deployment/api
```

`--to-revision=N` goes to a specific revision instead of the previous one.

</details>
