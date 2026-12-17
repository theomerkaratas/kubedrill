Before changing RBAC, find out what is true now:

```text
kubectl auth can-i --list --as=system:serviceaccount:NS:NAME -n NS
kubectl auth can-i delete secrets --as=... -n NS      yes / no
```
