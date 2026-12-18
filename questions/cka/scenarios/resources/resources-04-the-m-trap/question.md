# A Deployment that has never started

Deployment `search` in Namespace `catalog` has never started.

It was meant to have:

- request: **half a core**, **128 mebibytes**
- limit: **one core**, **256 mebibytes**

Fix the Deployment so its Pod runs with exactly these values.

<details>
<summary>Hint</summary>

`kubectl -n catalog get pods` and `describe` show the symptom. `kubectl set resources` or `kubectl edit` fixes it.

---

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

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n catalog set resources deployment search --requests=cpu=500m,memory=128Mi --limits=cpu=1,memory=256Mi
kubectl -n catalog rollout status deployment search --timeout=120s
```

</details>
