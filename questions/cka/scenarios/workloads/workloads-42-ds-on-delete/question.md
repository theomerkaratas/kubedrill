# Update a DaemonSet by hand

DaemonSet `shipper` in `workloads-42` must only replace a Pod after somebody deleted that Pod on purpose. Configure that.

<details>
<summary>Hint</summary>

`spec.updateStrategy.type`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n workloads-42 patch ds shipper --type=json -p '[{"op":"replace","path":"/spec/updateStrategy","value":{"type":"OnDelete"}}]'
```

</details>
