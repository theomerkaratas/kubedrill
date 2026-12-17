# Read Pods next door

ServiceAccount `scanner` exists in Namespace `hardtasks-26`. It must be able to `list` Pods in Namespace `hardtasks-26-target`, and nowhere else. Create Role and RoleBinding `scan-pods` where they belong.

<details>
<summary>Hint</summary>

Both objects go into the target Namespace.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n hardtasks-26-target create role scan-pods --verb=list --resource=pods
kubectl -n hardtasks-26-target create rolebinding scan-pods --role=scan-pods --serviceaccount=hardtasks-26:scanner
```

</details>
