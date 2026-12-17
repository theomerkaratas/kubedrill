# Drill: Give a user a built-in ClusterRole (5/5)

In Namespace `drrbc25` give user `elif` the built-in ClusterRole `edit`, **only in this Namespace**. Name the RoleBinding `elif`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drrbc25 create rolebinding elif --clusterrole=edit --user=elif
```

Try the next repetition without looking at the solution.

</details>
