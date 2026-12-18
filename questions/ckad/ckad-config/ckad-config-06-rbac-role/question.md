# Give a ServiceAccount limited permissions

ServiceAccount `deployer` exists in Namespace `ckad-rbac-role`. Give it permission to `get`, `list`, `create` and `delete` **Pods** in that Namespace, and nothing else. Name the Role `pod-manager` and the RoleBinding `deployer-binding`.

<details>
<summary>Hint 1</summary>

`kubectl create role --help` and `kubectl create rolebinding --help`. The subject of a ServiceAccount is written `--serviceaccount=<namespace>:<name>`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-rbac-role create role pod-manager --verb=get,list,create,delete --resource=pods
kubectl -n ckad-rbac-role create rolebinding deployer-binding --role=pod-manager --serviceaccount=ckad-rbac-role:deployer
kubectl auth can-i delete pods -n ckad-rbac-role --as=system:serviceaccount:ckad-rbac-role:deployer
```

</details>
