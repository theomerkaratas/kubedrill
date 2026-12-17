A **Deployment** says what you want: "3 copies of this Pod, always".

```text
Deployment  ──owns──▶  ReplicaSet  ──owns──▶  Pod  Pod  Pod
 (versions)            (how many)             (the app)
```

Delete a Pod and the ReplicaSet makes another one. You almost never create Pods by hand.
