# Release a gated Pod

Pod `launch` in `scheduling-39` is `SchedulingGated`. The launch has been approved: let it be scheduled, without recreating it.

<details>
<summary>Hint</summary>

`spec.schedulingGates` may be removed from a running object.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n scheduling-39 patch pod launch --type=json -p '[{"op":"remove","path":"/spec/schedulingGates"}]'
kubectl -n scheduling-39 wait --for=condition=Ready pod/launch --timeout=180s
```

</details>
