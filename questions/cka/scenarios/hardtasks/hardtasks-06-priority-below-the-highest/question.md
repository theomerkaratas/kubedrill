# A priority just below the highest

Create a PriorityClass `settlement` whose value is **one less than the highest user-defined PriorityClass** in the cluster. It must not be the default.

Then make Deployment `settler` in Namespace `hard-priority` use it, and wait until its Pods run with that priority.

**Constraints**
- Do **not** modify the existing PriorityClasses

<details>
<summary>Hint</summary>

`kubectl get priorityclass`, and leave out the ones starting with `system-`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create priorityclass settlement --value=74999
kubectl -n hard-priority patch deploy settler -p '{"spec":{"template":{"spec":{"priorityClassName":"settlement"}}}}'
kubectl -n hard-priority rollout status deploy settler --timeout=180s
```

</details>
