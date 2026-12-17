# Make it Burstable

Create Pod `spiky` in Namespace `resources-9` (image `nginx:1.27-alpine`) which is guaranteed `64Mi` of memory but may use up to `256Mi`.

<details>
<summary>Hint</summary>

requests.memory and limits.memory

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n resources-9 run spiky --image=nginx:1.27-alpine --overrides='{"spec":{"containers":[{"name":"spiky","image":"nginx:1.27-alpine","resources":{"requests":{"memory":"64Mi"},"limits":{"memory":"256Mi"}}}]}}'
```

</details>
