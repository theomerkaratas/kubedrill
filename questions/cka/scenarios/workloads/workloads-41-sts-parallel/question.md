# Start all replicas at once

Create StatefulSet `workers` in `workloads-41` with `3` replicas of `nginx:1.27-alpine` (label `app=workers`), whose Pods are started **all at once** instead of one after another.

<details>
<summary>Hint</summary>

`podManagementPolicy`, which can only be set at creation.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: workers, namespace: workloads-41}
spec:
  serviceName: workers
  replicas: 3
  podManagementPolicy: Parallel
  selector: {matchLabels: {app: workers}}
  template:
    metadata: {labels: {app: workers}}
    spec:
      terminationGracePeriodSeconds: 1
      containers: [{name: web, image: "nginx:1.27-alpine"}]
YAML
```

</details>
