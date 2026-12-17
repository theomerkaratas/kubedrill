# Most restarted Pod

One Pod in Namespace `mx-flaky` keeps restarting, the others don't. Write its name to `/course/monitoring-29/pod`.

<details>
<summary>Hint</summary>

`kubectl get pods` has a RESTARTS column.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mx-flaky get pods --sort-by='.status.containerStatuses[0].restartCount' -o name | tail -1 | cut -d/ -f2 > /course/monitoring-29/pod
```

</details>
