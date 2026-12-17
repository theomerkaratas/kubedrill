# Drill: Create a Secret from literals (3/5)

In Namespace `drcog23` create a generic Secret `api-login` with the key `client` set to `mobile`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drcog23 create secret generic api-login --from-literal=client=mobile
```

Try the next repetition without looking at the solution.

</details>
