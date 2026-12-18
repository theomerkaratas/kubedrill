# Deployment creates no Pods

Deployment `agent` in Namespace `hx-base` creates no Pods. Fix the **Deployment**. The Namespace must keep enforcing `baseline`.

<details>
<summary>Hint</summary>

Events of the ReplicaSet say what is forbidden.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n hx-base patch deploy agent --type=json -p '[{"op":"remove","path":"/spec/template/spec/hostNetwork"}]'
kubectl -n hx-base rollout status deploy agent --timeout=180s
```

</details>
