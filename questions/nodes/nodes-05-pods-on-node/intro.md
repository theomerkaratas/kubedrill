Before you touch a node you want to know who will notice:

```text
kubectl get pods -A --field-selector spec.nodeName=cka-worker
```
