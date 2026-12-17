# Quote the scheduler

Pod `giant` in `scheduling-44` is Pending. Save the events of this Pod to `/course/scheduling/44/why.txt`, so the file contains the scheduler's reason.

<details>
<summary>Hint</summary>

`kubectl get events --field-selector involvedObject.name=...`

</details>

<details>
<summary>Show solution</summary>

```bash
for i in $(seq 30); do kubectl -n scheduling-44 get events --field-selector involvedObject.name=giant | grep -q FailedScheduling && break; sleep 2; done
kubectl -n scheduling-44 get events --field-selector involvedObject.name=giant > /course/scheduling/44/why.txt
```

</details>
