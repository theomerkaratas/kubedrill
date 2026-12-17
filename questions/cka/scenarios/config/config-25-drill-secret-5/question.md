# Drill: Create a Secret from literals (5/5)

In Namespace `drcog25` create a generic Secret `cache-login` with the key `role` set to `reader`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drcog25 create secret generic cache-login --from-literal=role=reader
```

Try the next repetition without looking at the solution.

</details>
