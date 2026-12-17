# A label for the worker

Give node `cka-worker` the label `kubedrill.io/disk-31=nvme`.

<details>
<summary>Hint</summary>

`kubectl label node`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label node cka-worker kubedrill.io/disk-31=nvme --overwrite
```

</details>
