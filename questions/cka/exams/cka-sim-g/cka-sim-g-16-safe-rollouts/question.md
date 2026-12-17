# Protect an app during rollouts and drains

Deployment `cart` in Namespace `g-cart` runs 4 replicas with the label `app=cart`.

1. Configure its rolling update so that no Pod is taken down before a new one is ready, with up to `2` extra Pods
2. Create PodDisruptionBudget `cart` so that a node drain can take down at most `1` of its Pods at a time

<details>
<summary>Hint</summary>

`maxUnavailable` and `maxSurge` on the Deployment; `kubectl create pdb --help` for the budget.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n g-cart patch deployment cart -p '{"spec":{"strategy":{"rollingUpdate":{"maxUnavailable":0,"maxSurge":2}}}}'
kubectl -n g-cart create pdb cart --selector=app=cart --max-unavailable=1
```

</details>
