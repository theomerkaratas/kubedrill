# The log of the second container

Pod `twin` in `monitoring-38` has two containers. Save the log of container `audit` to `/course/monitoring/38/audit.txt`.

<details>
<summary>Hint</summary>

`kubectl logs <pod> -c <container>`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n monitoring-38 logs twin -c audit > /course/monitoring/38/audit.txt
```

</details>
