# Drill: Set a Pod Security level (3/5)

Label Namespace `dradn13` so that the Pod Security mode `audit` uses level `baseline`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label namespace dradn13 pod-security.kubernetes.io/audit=baseline
```

Try the next repetition without looking at the solution.

</details>
