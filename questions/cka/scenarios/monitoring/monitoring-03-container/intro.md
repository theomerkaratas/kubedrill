With several containers in a Pod, you say which one you mean:

```text
kubectl logs POD -c CONTAINER
kubectl logs POD --all-containers --prefix
```
