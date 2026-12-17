# Roll out a new version

Deployment `web` in Namespace `wl02` runs `nginx:1.27-alpine`.

1. Update it to `nginx:1.28-alpine`
2. Wait until the rollout has finished
3. Look at the ReplicaSets. Why are there two?

<details>
<summary>Hint 1</summary>

`kubectl set image --help`

</details>

<details>
<summary>Hint 2</summary>

The container is called `nginx`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wl02 set image deploy/web nginx=nginx:1.28-alpine
kubectl -n wl02 rollout status deploy/web --timeout=180s
kubectl -n wl02 get replicasets
```

The old ReplicaSet stays at 0 replicas. That is what makes a rollback possible.

</details>
