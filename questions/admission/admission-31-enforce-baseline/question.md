# Enforce the baseline standard

Make Namespace `admission-31` **reject** Pods that violate the `baseline` Pod Security Standard.

<details>
<summary>Hint</summary>

`pod-security.kubernetes.io/enforce`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label namespace admission-31 pod-security.kubernetes.io/enforce=baseline
```

</details>
