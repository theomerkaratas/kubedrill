# Undo a bad rollout

Someone updated Deployment `web` in Namespace `wl03` and the new Pod never starts.

1. Find out what is wrong
2. Roll back to the previous version

<details>
<summary>Hint 1</summary>

`kubectl -n wl03 get pods`

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n wl03 rollout undo deploy/web`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wl03 get pods
kubectl -n wl03 rollout history deploy/web
kubectl -n wl03 rollout undo deploy/web
kubectl -n wl03 rollout status deploy/web --timeout=180s
```

The new image tag does not exist. `undo` re-applies the Pod template of the previous ReplicaSet.

</details>
