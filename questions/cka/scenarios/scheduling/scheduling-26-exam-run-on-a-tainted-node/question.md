# Run on a tainted node

`cka-worker` is reserved with the taint `kubedrill.io/dedicated=render:NoSchedule`, so Deployment `render` in Namespace `sx-gpu` is Pending. Make the Deployment run there. **Don't remove the taint.**

<details>
<summary>Hint</summary>

`tolerations` with key, value and effect.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sx-gpu patch deploy render --type=json -p '[{"op":"add","path":"/spec/template/spec/tolerations","value":[{"key":"kubedrill.io/dedicated","operator":"Equal","value":"render","effect":"NoSchedule"}]}]'
kubectl -n sx-gpu rollout status deploy render --timeout=150s
```

</details>
