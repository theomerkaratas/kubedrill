# Expose a Deployment inside the cluster

Deployment `api` in Namespace `ckad-expose-service` runs 2 nginx Pods that listen on port `80`. Create a Service `api` that is reachable inside the cluster on port **8080** and forwards to port 80 of these Pods.

<details>
<summary>Hint 1</summary>

`kubectl expose --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-expose-service expose deployment api --port=8080 --target-port=80
```

Check with `kubectl -n ckad-expose-service get endpoints api`: two Pod IPs are listed.

</details>
