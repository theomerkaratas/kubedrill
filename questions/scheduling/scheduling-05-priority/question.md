# Create a PriorityClass

1. Create a PriorityClass `kubedrill-critical` with value `90000`. It must not be the global default
2. Make Deployment `web` in Namespace `sc05` use it

<details>
<summary>Hint 1</summary>

`kubectl create priorityclass --help`

</details>

<details>
<summary>Hint 2</summary>

The name goes into `spec.template.spec.priorityClassName`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create priorityclass kubedrill-critical --value=90000
kubectl -n sc05 patch deploy web -p '{"spec":{"template":{"spec":{"priorityClassName":"kubedrill-critical"}}}}'
kubectl -n sc05 rollout status deploy/web --timeout=180s
```

A PriorityClass is cluster-scoped, so it has no Namespace. The Pods refer to it by name.

</details>
