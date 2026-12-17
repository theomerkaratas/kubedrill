# A rollout that never finished

An image update of Deployment `search` in Namespace `e-search` went out an hour ago and never completed.

1. Write the image that is failing into `/course/sim-e/1/bad-image`
2. Return the Deployment to the last working version, so that all 2 replicas run it

<details>
<summary>Hint</summary>

`kubectl rollout history` and `kubectl rollout undo`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n e-search get deploy search -o jsonpath='{.spec.template.spec.containers[0].image}' > /course/sim-e/1/bad-image
kubectl -n e-search rollout undo deployment search
kubectl -n e-search rollout status deployment search --timeout=120s
```

</details>
