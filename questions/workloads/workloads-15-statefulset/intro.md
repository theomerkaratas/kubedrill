Deployment Pods get random names. StatefulSet Pods are numbered and keep their name:

```text
Deployment    db-7d4b9-x2k4p   db-7d4b9-q9wzl
StatefulSet   db-0             db-1
```

A StatefulSet names a headless Service in `serviceName`.
