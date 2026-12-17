# Short name for a custom kind

Typing `kubectl get certificaterotations` is tiresome. Add the short name `crot` to the CRD `certificaterotations.lab.kubedrill.io`.

<details>
<summary>Hint</summary>

`spec.names.shortNames`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch crd certificaterotations.lab.kubedrill.io --type=merge -p '{"spec":{"names":{"shortNames":["crot"]}}}'
```

</details>
