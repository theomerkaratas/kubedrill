# Too big for any node

Deployment `render` in Namespace `resources-14` asks for `400` CPUs; the author meant `400` **millicores**. Fix it and get the Pod running.

<details>
<summary>Hint</summary>

`kubectl set resources`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n resources-14 set resources deployment render --requests=cpu=400m
kubectl -n resources-14 rollout status deployment render --timeout=180s
```

</details>
