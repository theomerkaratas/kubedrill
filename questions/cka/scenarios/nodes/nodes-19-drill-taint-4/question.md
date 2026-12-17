# Drill: Taint a node (4/5)

Add the taint `kubedrill.io/spot=yes` with effect `PreferNoSchedule` to the node `cka-worker`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl taint node cka-worker kubedrill.io/spot=yes:PreferNoSchedule
```

Try the next repetition without looking at the solution.

</details>
