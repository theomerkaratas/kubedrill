A Service finds Pods by label. If the selector is wrong, it finds nothing.

```text
kubectl get endpointslices
kubectl get pods --show-labels
kubectl describe service NAME
```
