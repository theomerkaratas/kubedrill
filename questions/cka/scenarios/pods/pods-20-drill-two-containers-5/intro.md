Generate YAML for one container, then add the second to the list.

```text
kubectl run NAME --image=IMG --dry-run=client -o yaml > pod.yaml
spec:
  containers:
  - name: one
  - name: two
```
