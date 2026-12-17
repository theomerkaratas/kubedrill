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
