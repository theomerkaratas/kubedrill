# Warn first

Namespace `admission-32` should **warn** about Pods that violate the `restricted` standard, but still admit them.

<details>
<summary>Hint</summary>

`pod-security.kubernetes.io/warn`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label namespace admission-32 pod-security.kubernetes.io/warn=restricted
```

</details>
