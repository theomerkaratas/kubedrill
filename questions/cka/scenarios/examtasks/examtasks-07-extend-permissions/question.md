# Give CI one more permission

ServiceAccount `deployer` in Namespace `ci` can read Pods. Its pipeline now also has to **delete** Pods in that Namespace, and nothing more.

**Constraints**
- Role `pod-reader` and RoleBinding `pod-reader` are managed by another team. Do **not** modify them
- Do **not** grant anything cluster-wide

<details>
<summary>Hint</summary>

A second Role and a second RoleBinding. Verify with `kubectl auth can-i --as=...`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ci create role pod-deleter --verb=delete --resource=pods
kubectl -n ci create rolebinding pod-deleter --role=pod-deleter --serviceaccount=ci:deployer
```

</details>
