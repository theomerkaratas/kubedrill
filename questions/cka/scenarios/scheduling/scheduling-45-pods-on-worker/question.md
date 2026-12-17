# Who runs where?

Write the names of the Pods in `scheduling-45` that run on `cka-control-plane`, one per line, to `/course/scheduling/45/pods.txt`.

<details>
<summary>Hint</summary>

`--field-selector spec.nodeName=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n scheduling-45 get pods --field-selector spec.nodeName=cka-control-plane -o name | cut -d/ -f2 > /course/scheduling/45/pods.txt
```

</details>
