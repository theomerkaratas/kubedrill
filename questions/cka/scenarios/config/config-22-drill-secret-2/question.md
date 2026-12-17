# Drill: Create a Secret from literals (2/5)

In Namespace `drcog22` create a generic Secret `mail-login` with the key `host` set to `smtp.test`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drcog22 create secret generic mail-login --from-literal=host=smtp.test
```

Try the next repetition without looking at the solution.

</details>
