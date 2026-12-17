# Stuck in ContainerCreating

Pod `gate` in `troubleshoot-51` hangs in `ContainerCreating`. Fix it without changing or recreating the Pod. Any value will do for what is missing.

<details>
<summary>Hint</summary>

The events name what is missing.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n troubleshoot-51 create secret generic gate-keys --from-literal=key=anything
kubectl -n troubleshoot-51 wait --for=condition=Ready pod/gate --timeout=240s
```

</details>
