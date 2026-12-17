# Half a core

Create Pod `half` in Namespace `resources-6` (image `nginx:1.27-alpine`) requesting `0.05` of a CPU core, written in millicores.

<details>
<summary>Hint</summary>

Multiply the number of cores by 1000.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n resources-6 run half --image=nginx:1.27-alpine --overrides='{"spec":{"containers":[{"name":"half","image":"nginx:1.27-alpine","resources":{"requests":{"cpu":"50m"}}}]}}'
```

</details>
