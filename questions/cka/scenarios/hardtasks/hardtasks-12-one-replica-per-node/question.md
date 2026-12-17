# Never two on the same node

Deployment `frontdoor` in Namespace `hard-ha` runs 2 replicas on the same node. Change it so that the two replicas can **never** share a node, and both are running.

**Constraints**
- Keep 2 replicas and the image
- Do **not** remove any taint from any node

<details>
<summary>Hint</summary>

There are two nodes. One of them does not accept ordinary Pods. Also think about how a rolling update behaves when there is no third node.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n hard-ha patch deploy frontdoor -p '{"spec":{"strategy":{"type":"Recreate","rollingUpdate":null},"template":{"spec":{"tolerations":[{"key":"node-role.kubernetes.io/control-plane","operator":"Exists","effect":"NoSchedule"}],"affinity":{"podAntiAffinity":{"requiredDuringSchedulingIgnoredDuringExecution":[{"labelSelector":{"matchLabels":{"app":"frontdoor"}},"topologyKey":"kubernetes.io/hostname"}]}}}}}}'
kubectl -n hard-ha rollout status deploy frontdoor --timeout=180s
```

</details>
