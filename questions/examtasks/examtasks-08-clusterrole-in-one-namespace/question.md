# Use a ClusterRole in one Namespace only

ClusterRole `log-inspector` already exists. ServiceAccount `auditor` in Namespace `compliance` must get exactly its permissions, **only inside** Namespace `compliance`.

**Constraints**
- Do **not** modify ClusterRole `log-inspector`
- Do **not** create a new Role or ClusterRole

<details>
<summary>Hint</summary>

`kubectl create rolebinding --help`, look at `--clusterrole`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n compliance create rolebinding auditor --clusterrole=log-inspector --serviceaccount=compliance:auditor
```

</details>
