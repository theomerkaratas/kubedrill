# Events in order

Save the events of Namespace `monitoring-42`, sorted by creation time, to `/course/monitoring/42/events.txt`.

<details>
<summary>Hint</summary>

`--sort-by=.metadata.creationTimestamp`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n monitoring-42 get events --sort-by=.metadata.creationTimestamp > /course/monitoring/42/events.txt
```

</details>
