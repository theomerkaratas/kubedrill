All the scheduler does is fill in one field: **`spec.nodeName`**.

```text
new Pod, nodeName empty  ──▶  scheduler picks a node  ──▶  nodeName: cka-worker
new Pod, nodeName set    ──▶  scheduler is skipped    ──▶  kubelet just starts it
```
