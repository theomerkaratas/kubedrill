Before rebooting a node, you move its work elsewhere:

```text
kubectl drain <node> --ignore-daemonsets --delete-emptydir-data
  1. marks it unschedulable
  2. evicts the Pods on it
```

Pods without a controller need `--force`, and are gone afterwards.
