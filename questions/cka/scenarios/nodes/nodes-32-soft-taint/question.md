# A soft taint

Add the taint `kubedrill.io/noisy-32=true` with effect `PreferNoSchedule` to node `cka-worker`.

<details>
<summary>Hint</summary>

`kubectl taint node key=value:Effect`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl taint node cka-worker kubedrill.io/noisy-32=true:PreferNoSchedule
```

</details>
