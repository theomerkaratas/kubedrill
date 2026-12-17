# Drill: Set a Pod Security level (4/5)

Label Namespace `dradn14` so that the Pod Security mode `enforce` uses level `restricted`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label namespace dradn14 pod-security.kubernetes.io/enforce=restricted
```

Try the next repetition without looking at the solution.

</details>
