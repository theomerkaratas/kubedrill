Changing the Pod template starts a **rolling update**: a second ReplicaSet grows while the first shrinks.

```text
old ReplicaSet   3  2  1  0
new ReplicaSet   0  1  2  3      traffic never drops to zero
```

`kubectl rollout status` waits for it, `kubectl rollout history` lists the versions.
