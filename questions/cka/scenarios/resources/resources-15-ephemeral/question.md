# Limit the disk too

Create Pod `scratch` in Namespace `resources-15` (image `nginx:1.27-alpine`) requesting `200Mi` of ephemeral storage and limited to `1Gi`.

<details>
<summary>Hint</summary>

It goes next to cpu and memory under `requests` and `limits`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n resources-15 run scratch --image=nginx:1.27-alpine --overrides='{"spec":{"containers":[{"name":"scratch","image":"nginx:1.27-alpine","resources":{"requests":{"ephemeral-storage":"200Mi"},"limits":{"ephemeral-storage":"1Gi"}}}]}}'
```

</details>
