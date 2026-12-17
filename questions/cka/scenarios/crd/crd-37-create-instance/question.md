# Use a custom resource

A CRD for kind `Ticket` (group `c37.kubedrill.io`) is installed. Create Ticket `disk-full` in `crd-37` with `spec.severity: high`.

<details>
<summary>Hint</summary>

`kubectl api-resources --api-group=c37.kubedrill.io`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: c37.kubedrill.io/v1
kind: Ticket
metadata: {name: disk-full, namespace: crd-37}
spec: {severity: high}
YAML
```

</details>
