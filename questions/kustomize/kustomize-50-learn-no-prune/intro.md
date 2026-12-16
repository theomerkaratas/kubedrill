You remove a file from `resources` and run `kubectl apply -k` again. What happens to that object in the cluster?

**Nothing.**

```text
kustomization says      cluster has
 before:  A  B           A  B
 after:   A              A  B     ◀── B is still there, now an orphan
```

`apply` only looks at what is in front of it. It has no memory of what you applied last time, unlike Helm, which keeps the previous revision and deletes what disappeared. With plain Kustomize, removing is a separate, deliberate step.
