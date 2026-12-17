# Drill: Taint a node (3/5)

Add the taint `kubedrill.io/gpu=true` with effect `NoSchedule` to the node `cka-worker`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl taint node cka-worker kubedrill.io/gpu=true:NoSchedule
```

Try the next repetition without looking at the solution.

</details>
