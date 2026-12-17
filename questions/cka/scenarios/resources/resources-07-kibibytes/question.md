# Kibibytes to mebibytes

A ticket asks for a memory limit of `131072Ki`. Create Pod `conv` in Namespace `resources-7` (image `nginx:1.27-alpine`) with that limit **written in Mi**, and a request of half of it, also in Mi.

<details>
<summary>Hint</summary>

131072 / 1024

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n resources-7 run conv --image=nginx:1.27-alpine --overrides='{"spec":{"containers":[{"name":"conv","image":"nginx:1.27-alpine","resources":{"requests":{"memory":"64Mi"},"limits":{"memory":"128Mi"}}}]}}'
```

</details>
