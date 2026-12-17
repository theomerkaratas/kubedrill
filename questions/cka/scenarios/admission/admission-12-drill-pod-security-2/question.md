# Drill: Set a Pod Security level (2/5)

Label Namespace `dradn12` so that the Pod Security mode `warn` uses level `restricted`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label namespace dradn12 pod-security.kubernetes.io/warn=restricted
```

Try the next repetition without looking at the solution.

</details>
