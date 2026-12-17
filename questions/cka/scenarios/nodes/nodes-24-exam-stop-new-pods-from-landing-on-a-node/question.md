# Stop new Pods from landing on a node

`cka-worker` shows disk warnings. Make sure **no new Pods** are scheduled on it, but leave the Pods that already run there untouched.

<details>
<summary>Hint</summary>

One of `drain` and `cordon` evicts.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl cordon cka-worker
```

</details>
