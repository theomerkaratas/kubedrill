# Drill: Create a Secret from literals (4/5)

In Namespace `drcog24` create a generic Secret `git-login` with the key `account` set to `deployer`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drcog24 create secret generic git-login --from-literal=account=deployer
```

Try the next repetition without looking at the solution.

</details>
