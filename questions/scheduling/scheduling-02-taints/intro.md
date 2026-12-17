A **taint** is on the node and says "stay away". A **toleration** is on the Pod and says "that doesn't bother me".

```text
node:  kubedrill.io/team=ml:NoSchedule
          │
pod A  no toleration     ──▶  Pending
pod B  tolerates it      ──▶  may be scheduled here
```

A toleration allows. It doesn't attract.
