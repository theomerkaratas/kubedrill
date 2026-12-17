A Kubernetes node is a router for its Pods. The kernel only forwards packets if this setting is on:

```text
sysctl net.ipv4.ip_forward
```
