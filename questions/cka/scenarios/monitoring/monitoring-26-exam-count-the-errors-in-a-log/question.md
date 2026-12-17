# Count the errors in a log

Pod `orders` in Namespace `mx-orders` has written its startup log. Write the **number** of log lines that contain `ERROR` into `/course/monitoring-26/errors`.

<details>
<summary>Hint</summary>

`kubectl logs` and `grep -c`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mx-orders logs orders | grep -c ERROR > /course/monitoring-26/errors
```

</details>
