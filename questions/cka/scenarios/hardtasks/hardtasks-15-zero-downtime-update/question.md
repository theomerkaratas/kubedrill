# Update without losing capacity

Deployment `tickets` in Namespace `hard-rollout` runs `nginx:1.27-alpine` with 3 replicas.

1. Configure it so that during an update there are never fewer than 3 ready Pods and never more than 4 Pods in total
2. Update it to `nginx:1.29-alpine` and wait for the rollout to finish
3. The new revision must show the change cause `security update` in `kubectl rollout history`
4. Write the number of the new revision into `/course/hard/15/revision`

<details>
<summary>Hint</summary>

The change cause comes from the annotation `kubernetes.io/change-cause`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n hard-rollout patch deploy tickets -p '{"spec":{"strategy":{"rollingUpdate":{"maxUnavailable":0,"maxSurge":1}}}}'
kubectl -n hard-rollout set image deploy/tickets main=nginx:1.29-alpine
kubectl -n hard-rollout annotate deploy tickets kubernetes.io/change-cause="security update" --overwrite
kubectl -n hard-rollout rollout status deploy tickets --timeout=240s
kubectl -n hard-rollout get deploy tickets -o jsonpath='{.metadata.annotations.deployment\.kubernetes\.io/revision}' > /course/hard/15/revision
```

</details>
