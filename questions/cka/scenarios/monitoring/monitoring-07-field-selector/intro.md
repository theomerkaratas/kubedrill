Labels filter by what people wrote on objects. **Field selectors** filter by fields of the object itself:

```text
kubectl get pods --field-selector=status.phase=Pending
kubectl get pods -A --field-selector=spec.nodeName=cka-worker
```
