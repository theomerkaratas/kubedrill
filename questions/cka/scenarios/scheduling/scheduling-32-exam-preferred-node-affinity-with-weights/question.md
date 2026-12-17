# Preferred node affinity with weights

Deployment `nightly` in Namespace `sx-batch` should **prefer** nodes labelled `kubedrill.io/pool=spot` with weight `80`, and still run when there is no such node. Configure that and make sure it is running.

<details>
<summary>Hint</summary>

`preferredDuringSchedulingIgnoredDuringExecution`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sx-batch patch deploy nightly --type=json -p '[{"op":"add","path":"/spec/template/spec/affinity","value":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"weight":80,"preference":{"matchExpressions":[{"key":"kubedrill.io/pool","operator":"In","values":["spot"]}]}}]}}}]'
kubectl -n sx-batch rollout status deploy nightly --timeout=150s
```

</details>
