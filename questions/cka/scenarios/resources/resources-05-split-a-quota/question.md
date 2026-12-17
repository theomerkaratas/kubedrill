# Split a quota between replicas

Namespace `analytics` has a ResourceQuota `budget`. Deployment `workers` should run **4 replicas**, but each Pod asks for so much that they don't all fit.

Give every Pod the **largest equal share** of the quota, for all four values: CPU request, memory request, CPU limit and memory limit. Write memory in `Mi` and CPU in `m`.

Don't change the quota or the number of replicas.

<details>
<summary>Hint</summary>

`kubectl -n analytics describe quota budget`, then divide each hard value by 4.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n analytics describe quota budget
# requests: 1 cpu / 4 = 250m, 1Gi / 4 = 256Mi    limits: 2 cpu / 4 = 500m, 2Gi / 4 = 512Mi
# Scale to 0 first: during a rolling update old and new Pods count against the quota together
kubectl -n analytics scale deployment workers --replicas=0
kubectl -n analytics wait --for=delete pod -l app=workers --timeout=120s || true
kubectl -n analytics set resources deployment workers --requests=cpu=250m,memory=256Mi --limits=cpu=500m,memory=512Mi
kubectl -n analytics scale deployment workers --replicas=4
kubectl -n analytics rollout status deployment workers --timeout=180s
```

</details>
