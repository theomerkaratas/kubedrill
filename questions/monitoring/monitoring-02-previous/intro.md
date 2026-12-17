After a crash, `kubectl logs` shows the **new** container, which may not have said anything useful yet. The last words of the old one are still available:

```text
kubectl logs POD --previous
```
