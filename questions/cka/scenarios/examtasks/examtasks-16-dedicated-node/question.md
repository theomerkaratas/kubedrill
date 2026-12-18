# Pod must run on a specific node

Deployment `encoder` in Namespace `render` is `Pending`. It must run on node `cka-worker`.

Get it running there.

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
