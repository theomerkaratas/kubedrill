Containers run as root unless somebody says otherwise.

```text
spec:
  securityContext:
    runAsUser: 1000      every container in the Pod
```
