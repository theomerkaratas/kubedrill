# Access to exactly one Secret

In Namespace `f-secure` there are several Secrets. A rotation job needs access to **one** of them.

1. Create ServiceAccount `rotator`
2. Create Role and RoleBinding `rotator`, so that it can `get` and `update` Secret `api-token`, and no other Secret

<details>
<summary>Hint</summary>

A Role rule can carry `resourceNames`. `kubectl create role --resource-name=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n f-secure create serviceaccount rotator
kubectl -n f-secure create role rotator --verb=get,update --resource=secrets --resource-name=api-token
kubectl -n f-secure create rolebinding rotator --role=rotator --serviceaccount=f-secure:rotator
```

</details>
