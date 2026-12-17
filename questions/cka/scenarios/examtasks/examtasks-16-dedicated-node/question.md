# Run on a dedicated node

Node `cka-worker` is reserved for batch work with a taint. Deployment `encoder` in Namespace `render` is batch work and must run on that node, but it is Pending.

Make it run on `cka-worker`.

**Constraints**
- Do **not** remove or change the taint on the node

<details>
<summary>Hint</summary>

`kubectl describe node cka-worker | grep Taints`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n render patch deploy encoder -p '{"spec":{"template":{"spec":{"tolerations":[{"key":"kubedrill.io/dedicated","operator":"Equal","value":"batch","effect":"NoSchedule"}]}}}}'
```

</details>
