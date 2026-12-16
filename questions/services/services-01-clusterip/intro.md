Pods come and go, and their IPs with them. A **Service** is a stable name and IP in front of them.

```text
client ──▶ Service web  10.96.x.x:8080 ──▶  Pod :80
           selector app=web            └─▶  Pod :80
            port (yours)   targetPort (the container's)
```
