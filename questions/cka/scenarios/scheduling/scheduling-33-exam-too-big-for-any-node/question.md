# Deployment can't be scheduled

Deployment `embed` in Namespace `sx-ai` can't be scheduled. Its owner says it needs `200m` CPU, and that the value in the manifest is a unit mistake. Fix the request.

<details>
<summary>Hint</summary>

`kubectl describe pod` says which resource is insufficient.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sx-ai set resources deploy embed --requests=cpu=200m
kubectl -n sx-ai rollout status deploy embed --timeout=150s
```

</details>
