# Create a Deployment

In Namespace `wl01`:

1. Create a Deployment `shop` with image `nginx:1.27-alpine` and `3` replicas
2. Delete one of its Pods, and watch what happens
3. Leave it with all 3 Pods running

<details>
<summary>Hint 1</summary>

`kubectl create deployment --help` has a flag for replicas.

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n wl01 create deployment shop --image=nginx:1.27-alpine --replicas=3`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wl01 create deployment shop --image=nginx:1.27-alpine --replicas=3
kubectl -n wl01 rollout status deploy/shop --timeout=180s
kubectl -n wl01 get pods
```

A deleted Pod is replaced within seconds, because the ReplicaSet compares "wanted: 3" with "have: 2" all the time.

</details>
