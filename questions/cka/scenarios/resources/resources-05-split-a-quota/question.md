# Split a quota between replicas

Namespace `analytics` has a ResourceQuota `budget`. Deployment `workers` should run **4 replicas**, but not all of its Pods exist.

Give every Pod the **largest equal share** of the quota, for all four values: CPU request, memory request, CPU limit and memory limit. Write memory in `Mi` and CPU in `m`.

Don't change the quota or the number of replicas.

<details>
<summary>Hint</summary>

`kubectl -n analytics describe quota budget`, then divide each hard value by 4.

---

A **ResourceQuota** limits the *sum* over all Pods of a Namespace. So the question is usually a division:

```
quota for requests.memory:  1Gi  = 1024Mi
replicas:                   4
                            ------
per Pod:                    1024Mi / 4 = 256Mi

quota for requests.cpu:     1    = 1000m
per Pod:                    1000m / 4  = 250m
```

Always convert to the small unit first (`Gi` → `Mi`, cores → `m`), then divide.

If the sum would go over the quota, the Pod is **not created at all**. You won't see a Pending Pod. The message is in the events of the ReplicaSet:

```
kubectl -n <ns> get events | grep -i quota
kubectl -n <ns> describe quota
```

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
