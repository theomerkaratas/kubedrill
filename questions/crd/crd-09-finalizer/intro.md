A **finalizer** says: "don't really delete this until my controller has cleaned up".

```text
kubectl delete  ──▶  deletionTimestamp is set
                       │  finalizers: [example.com/cleanup]
                       ▼
                     waits for someone to remove the finalizer ...
```

If the controller no longer exists, it waits forever.
