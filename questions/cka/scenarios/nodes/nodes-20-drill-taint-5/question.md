# Drill: Taint a node (5/5)

Add the taint `kubedrill.io/team=ml` with effect `NoSchedule` to the node `cka-worker`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl taint node cka-worker kubedrill.io/team=ml:NoSchedule
```

Try the next repetition without looking at the solution.

</details>
