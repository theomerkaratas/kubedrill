# A Pod with no events

Pod `invoice` in Namespace `sx-legacy` has been `Pending` for days and has **no events at all**. Find out why and get it running with the default scheduler. You may recreate the Pod.

<details>
<summary>Hint</summary>

Check `spec.schedulerName`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sx-legacy get pod invoice -o yaml | sed 's/schedulerName: .*/schedulerName: default-scheduler/' > /course/scheduling-30/pod.yaml
kubectl replace --force -f /course/scheduling-30/pod.yaml
```

</details>
