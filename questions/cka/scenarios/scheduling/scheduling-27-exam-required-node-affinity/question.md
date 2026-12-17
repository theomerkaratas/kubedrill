# Required node affinity

Create Deployment `replica` in Namespace `sx-db` (image `nginx:1.27-alpine`) which may **only** be scheduled on nodes whose label `kubedrill.io/disk` is `ssd` or `nvme`. Then label `cka-worker` so that it runs there with value `nvme`.

<details>
<summary>Hint</summary>

`requiredDuringSchedulingIgnoredDuringExecution` with operator `In`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: replica, namespace: sx-db}
spec:
  selector:
    matchLabels: {app: replica}
  template:
    metadata:
      labels: {app: replica}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
      affinity:
        nodeAffinity:
          requiredDuringSchedulingIgnoredDuringExecution:
            nodeSelectorTerms:
              - matchExpressions:
                  - {key: kubedrill.io/disk, operator: In, values: [ssd, nvme]}
EOF
kubectl label node cka-worker kubedrill.io/disk=nvme --overwrite
kubectl -n sx-db rollout status deploy replica --timeout=150s
```

</details>
