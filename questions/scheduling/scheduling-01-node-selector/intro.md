The simplest placement rule: **labels on the node, `nodeSelector` on the Pod**.

```text
node  cka-worker   labels: kubedrill.io/disk=ssd
                              ▲
pod   nodeSelector:  kubedrill.io/disk: ssd      match ⇒ may run here
```
