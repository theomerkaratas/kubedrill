# Drill: Set a Pod Security level (1/5)

Label Namespace `dradn11` so that the Pod Security mode `enforce` uses level `baseline`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label namespace dradn11 pod-security.kubernetes.io/enforce=baseline
```

Try the next repetition without looking at the solution.

</details>
