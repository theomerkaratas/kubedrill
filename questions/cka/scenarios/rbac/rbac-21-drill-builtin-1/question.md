# Drill: Give a user a built-in ClusterRole (1/5)

In Namespace `drrbc21` give user `ayse` the built-in ClusterRole `view`, **only in this Namespace**. Name the RoleBinding `ayse`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drrbc21 create rolebinding ayse --clusterrole=view --user=ayse
```

Try the next repetition without looking at the solution.

</details>
