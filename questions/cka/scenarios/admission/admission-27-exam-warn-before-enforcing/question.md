# Warn before enforcing

Before `restricted` is enforced in Namespace `jx-soft`, the team wants to **see warnings** for violating Pods while everything keeps being admitted. Configure the Namespace.

<details>
<summary>Hint</summary>

Pod Security Admission has the modes `enforce`, `audit` and `warn`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label namespace jx-soft pod-security.kubernetes.io/warn=restricted
```

</details>
