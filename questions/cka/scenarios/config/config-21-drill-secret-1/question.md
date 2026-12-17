# Drill: Create a Secret from literals (1/5)

In Namespace `drcog21` create a generic Secret `db-login` with the key `user` set to `reporter`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drcog21 create secret generic db-login --from-literal=user=reporter
```

Try the next repetition without looking at the solution.

</details>
