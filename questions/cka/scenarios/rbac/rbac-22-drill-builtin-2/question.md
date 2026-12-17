# Drill: Give a user a built-in ClusterRole (2/5)

In Namespace `drrbc22` give user `boris` the built-in ClusterRole `edit`, **only in this Namespace**. Name the RoleBinding `boris`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drrbc22 create rolebinding boris --clusterrole=edit --user=boris
```

Try the next repetition without looking at the solution.

</details>
