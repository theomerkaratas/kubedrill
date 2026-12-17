A **ResourceQuota** limits the total for a Namespace: how many Pods, how much CPU, how many Services.

```text
quota: pods 2
  pod 1  ✓
  pod 2  ✓
  pod 3  ✗  Error: exceeded quota
```
