# Drill: Give a user a built-in ClusterRole (4/5)

In Namespace `drrbc24` give user `deniz` the built-in ClusterRole `view`, **only in this Namespace**. Name the RoleBinding `deniz`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drrbc24 create rolebinding deniz --clusterrole=view --user=deniz
```

Try the next repetition without looking at the solution.

</details>
