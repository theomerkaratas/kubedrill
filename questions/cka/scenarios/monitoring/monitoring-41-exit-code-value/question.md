# With which code did it exit?

Pod `migrate` in `monitoring-41` failed. Write the **exit code** of its container to `/course/monitoring/41/code.txt`.

<details>
<summary>Hint</summary>

`kubectl describe pod` or jsonpath.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n monitoring-41 get pod migrate -o jsonpath='{.status.containerStatuses[0].state.terminated.exitCode}' > /course/monitoring/41/code.txt
```

</details>
