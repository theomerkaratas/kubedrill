# Drill: Give a user a built-in ClusterRole (3/5)

In Namespace `drrbc23` give user `carla` the built-in ClusterRole `admin`, **only in this Namespace**. Name the RoleBinding `carla`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drrbc23 create rolebinding carla --clusterrole=admin --user=carla
```

Try the next repetition without looking at the solution.

</details>
