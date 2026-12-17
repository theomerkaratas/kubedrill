# Events sorted by time

Write a command into `/course/monitoring-30/events.sh` which prints the events of Namespace `mx-events` **sorted by creation time**, using kubectl.

<details>
<summary>Hint</summary>

`--sort-by`

</details>

<details>
<summary>Show solution</summary>

```bash
echo "kubectl get events -n mx-events --sort-by=.metadata.creationTimestamp" > /course/monitoring-30/events.sh
```

</details>
