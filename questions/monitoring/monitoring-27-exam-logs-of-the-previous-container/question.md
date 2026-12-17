# Logs of the previous container

Pod `payout` in Namespace `mx-pay` has restarted. Save the logs of its **previous** container instance to `/course/monitoring-27/previous.log`.

<details>
<summary>Hint</summary>

`kubectl logs --previous`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mx-pay logs payout --previous > /course/monitoring-27/previous.log
```

</details>
