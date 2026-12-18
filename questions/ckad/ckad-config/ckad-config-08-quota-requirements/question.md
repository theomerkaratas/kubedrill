# Satisfy a ResourceQuota

In Namespace `ckad-quota-requirements` the Deployment `batch` should have 2 replicas but has none running. Find out why and fix the Deployment: every container requests `100m` CPU and `64Mi` memory, and is limited to `200m` CPU and `128Mi` memory. Do not change the quota.

<details>
<summary>Hint 1</summary>

`kubectl -n ckad-quota-requirements describe quota` and `kubectl -n ckad-quota-requirements describe rs`. `kubectl set resources` sets requests and limits.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-quota-requirements set resources deployment batch --requests=cpu=100m,memory=64Mi --limits=cpu=200m,memory=128Mi
kubectl -n ckad-quota-requirements rollout status deployment/batch
```

The Namespace quota needs requests and limits on every container. Without them the ReplicaSet cannot create Pods (`must specify limits.cpu ...`).

</details>
