# Pod rejected by a LimitRange

Deployment `render` in Namespace `jx-max` creates no Pods because of a LimitRange. Change the **Deployment** so that it uses the highest memory limit that is allowed. Don't change the LimitRange.

<details>
<summary>Hint</summary>

The ReplicaSet's events name the maximum.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n jx-max set resources deploy render --limits=memory=256Mi --requests=memory=128Mi
kubectl -n jx-max rollout status deploy render --timeout=180s
```

</details>
