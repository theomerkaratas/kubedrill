# Last lines only

Pod `importer` in Namespace `mx-long` printed several thousand lines. Save only the **last 20** of them to `/course/monitoring-35/tail.log`.

<details>
<summary>Hint</summary>

`kubectl logs --tail`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mx-long logs importer --tail=20 > /course/monitoring-35/tail.log
```

</details>
