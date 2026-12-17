# Who restarts the most?

Write the name of the Pod in `monitoring-40` with the most restarts to `/course/monitoring/40/worst.txt`.

<details>
<summary>Hint</summary>

`kubectl get pods --sort-by='.status.containerStatuses[0].restartCount'`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n monitoring-40 get pods --sort-by='.status.containerStatuses[0].restartCount' -o name | tail -1 | cut -d/ -f2 > /course/monitoring/40/worst.txt
```

</details>
