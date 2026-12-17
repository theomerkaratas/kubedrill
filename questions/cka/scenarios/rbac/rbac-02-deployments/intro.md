Resources belong to **API groups**. Pods are in the core group `""`, Deployments are in `apps`. A rule with the wrong group matches nothing, silently.

```text
kubectl api-resources     shows the group of every resource
```
