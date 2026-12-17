# What runs on this node

Write all Pods of Namespace `nx-inv` that run on node `cka-worker` to `/course/nodes-29/pods`, as printed by `-o name`.

<details>
<summary>Hint</summary>

`--field-selector spec.nodeName=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n nx-inv get pods --field-selector spec.nodeName=cka-worker -o name > /course/nodes-29/pods
```

</details>
