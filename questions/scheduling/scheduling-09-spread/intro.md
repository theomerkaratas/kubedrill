Three replicas on one node is not high availability. **Pod anti-affinity** says: don't put me where a Pod like me already runs.

```text
topologyKey: kubernetes.io/hostname    "where" = the same node
labelSelector: app=web                 "like me" = has this label
```
