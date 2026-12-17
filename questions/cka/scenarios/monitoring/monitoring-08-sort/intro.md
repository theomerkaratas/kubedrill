`kubectl get` can sort by any field, given as a JSONPath:

```text
kubectl get pods --sort-by=.metadata.creationTimestamp
kubectl get pv   --sort-by=.spec.capacity.storage
```
