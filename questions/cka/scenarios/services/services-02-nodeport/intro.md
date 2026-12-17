A **NodePort** Service opens the same port on every node, so traffic from outside the cluster can get in.

```text
outside ──▶ any-node:30741 ──▶ Service ──▶ Pod:80
                (30000-32767)
```
