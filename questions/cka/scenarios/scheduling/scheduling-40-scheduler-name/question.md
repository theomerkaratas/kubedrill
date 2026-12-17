# A scheduler that does not exist

Pod `orphan` in `scheduling-40` is Pending and has **no events at all**. Get it running.

<details>
<summary>Hint</summary>

Look at `spec.schedulerName`. Recreate the Pod.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n scheduling-40 get pod orphan -o yaml | sed 's/schedulerName: turbo-scheduler/schedulerName: default-scheduler/' | kubectl replace --force -f -
kubectl -n scheduling-40 wait --for=condition=Ready pod/orphan --timeout=180s
```

</details>
