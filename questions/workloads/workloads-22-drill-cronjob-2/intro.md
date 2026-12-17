minute hour day-of-month month day-of-week

```text
kubectl create cronjob NAME --image=busybox:1.36 --schedule="*/5 * * * *" -- date
```
