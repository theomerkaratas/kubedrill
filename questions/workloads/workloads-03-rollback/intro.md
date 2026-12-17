When a rolling update gets stuck, the old Pods keep serving. You don't have to work out the old image by hand:

```text
kubectl rollout history deploy/web     what were the versions?
kubectl rollout undo    deploy/web     back to the previous one
```
