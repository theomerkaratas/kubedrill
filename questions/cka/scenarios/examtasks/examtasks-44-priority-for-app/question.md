# Raise the priority of an app

Create PriorityClass `examtasks-44-high` with value `77000` and make Deployment `payments` in Namespace `examtasks-44` use it.

<details>
<summary>Hint</summary>

`kubectl create priorityclass`, then `spec.template.spec.priorityClassName`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create priorityclass examtasks-44-high --value=77000
kubectl -n examtasks-44 patch deployment payments -p '{"spec":{"template":{"spec":{"priorityClassName":"examtasks-44-high"}}}}'
kubectl -n examtasks-44 rollout status deployment payments --timeout=180s
```

</details>
