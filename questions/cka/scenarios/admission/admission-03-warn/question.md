# Warn before you enforce

Configure Namespace `ad03` so that users get a **warning** for Pods that violate `restricted`, while nothing is refused.

<details>
<summary>Hint 1</summary>

Only the `warn` label.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label namespace ad03 pod-security.kubernetes.io/warn=restricted
```

When the warnings have stopped, change `warn` to `enforce`.

</details>
