One letter changes everything, and Kubernetes accepts all of these without complaint:

```
memory: 128Mi   128 mebibytes          what you almost always want
memory: 128M    128 megabytes          a bit less
memory: 128m    0.128 bytes            m is MILLI, also for memory!

cpu: 500m       half a core            what you wanted
cpu: 500        five hundred cores     no node has this, the Pod stays Pending
```

So:

- **`m` belongs to CPU.** Never write it for memory.
- **`Mi` / `Gi` belong to memory.** Never write them for CPU.

When a Pod is stuck in `Pending` with `Insufficient cpu`, or cannot start with a memory error, read the units in its `resources` first.
