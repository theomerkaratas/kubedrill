# Pending because of a node selector

The Pod of Deployment `trainer` in Namespace `tx-ml` is `Pending`. It is meant to run on the node `cka-worker`. Fix it **by changing the node**, not the Deployment. The Deployment must stay as it is.

<details>
<summary>Hint</summary>

`kubectl describe pod`, then `kubectl label node`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label node cka-worker kubedrill.io/accelerator=a100 --overwrite
kubectl -n tx-ml rollout status deploy trainer --timeout=150s
```

</details>
