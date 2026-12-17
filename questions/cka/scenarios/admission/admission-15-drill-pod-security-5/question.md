# Drill: Set a Pod Security level (5/5)

Label Namespace `dradn15` so that the Pod Security mode `warn` uses level `baseline`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label namespace dradn15 pod-security.kubernetes.io/warn=baseline
```

Try the next repetition without looking at the solution.

</details>
