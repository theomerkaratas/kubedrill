# Expose a Deployment inside the cluster

Deployment `web` in Namespace `sv01` listens on port `80`. Create a ClusterIP Service `web` for it, reachable on port `8080`.

<details>
<summary>Hint 1</summary>

`kubectl expose --help`

</details>

<details>
<summary>Hint 2</summary>

You need both `--port` and `--target-port`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sv01 expose deploy web --port=8080 --target-port=80
```

`port` is what clients connect to, `targetPort` is where the container listens. They don't have to be the same.

</details>
