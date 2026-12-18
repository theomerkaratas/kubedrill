# Pending for three reasons

Deployment `crunch` in Namespace `harder-07` has a Pod that stays `Pending`. It must run on node `cka-worker`, which is reserved for batch work.

Make the Pod run. Do not change anything on the nodes.

**Constraints**
- Do **not** change the taints or labels of any node

<details>
<summary>Hint</summary>

`kubectl describe pod` lists every reason the scheduler turned a node down, one per line.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n harder-07"
$n patch deployment crunch --type=json -p '[
 {"op":"replace","path":"/spec/template/spec/nodeSelector","value":{"kubedrill.io/pool":"batch"}},
 {"op":"add","path":"/spec/template/spec/tolerations","value":[{"key":"kubedrill.io/dedicated","operator":"Equal","value":"batch","effect":"NoSchedule"}]},
 {"op":"replace","path":"/spec/template/spec/containers/0/resources/requests/cpu","value":"100m"}]'
$n rollout status deployment crunch --timeout=120s
```

</details>
