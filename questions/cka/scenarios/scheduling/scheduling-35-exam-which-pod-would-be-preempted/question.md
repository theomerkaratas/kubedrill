# Which Pod would be preempted

Namespace `sx-prio` runs three Pods with different priorities. If the scheduler had to preempt **one** of them to make room, which would it pick first based on priority? Write the Pod name into `/course/scheduling-35/victim`.

<details>
<summary>Hint</summary>

`kubectl get pods -o custom-columns=NAME:.metadata.name,PRIO:.spec.priority`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sx-prio get pods --sort-by=.spec.priority -o jsonpath='{.items[0].metadata.name}' > /course/scheduling-35/victim
```

</details>
