With `clusterIP: None` a Service gets no virtual IP. DNS answers with **the Pod IPs themselves**, and the client picks. Databases and StatefulSets use this.

```text
normal     nslookup web  ──▶  10.96.44.7
headless   nslookup web  ──▶  10.244.1.5, 10.244.1.6
```
