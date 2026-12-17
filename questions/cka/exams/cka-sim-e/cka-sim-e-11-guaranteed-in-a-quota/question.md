# Guaranteed Pods inside a quota

Deployment `trading` in Namespace `e-trading` has to run 3 replicas, but the Namespace has a ResourceQuota and nothing comes up.

Set the resources of its container so that:

- the Pods get QoS class **Guaranteed**
- the three replicas together use **exactly** the CPU and memory requests the quota allows

<details>
<summary>Hint</summary>

Guaranteed means requests equal limits, for CPU and memory. Divide the quota by 3, in `m` and `Mi`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n e-trading describe quota
kubectl -n e-trading set resources deployment trading --requests=cpu=200m,memory=256Mi --limits=cpu=200m,memory=256Mi
kubectl -n e-trading rollout status deployment trading --timeout=180s
```

</details>
