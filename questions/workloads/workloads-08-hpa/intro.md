A **HorizontalPodAutoscaler** changes `replicas` for you, based on usage.

```text
CPU usage / CPU request  >  target   ──▶  more Pods
CPU usage / CPU request  <  target   ──▶  fewer Pods  (within min..max)
```

The percentage is relative to the Pod's **CPU request**, so without a request an HPA can't work. Reading real usage needs metrics-server; this lab has none, so here you only configure it.
