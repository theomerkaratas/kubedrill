# Allow kubectl exec

Create a Role `debugger` in Namespace `rb14` that allows `create` on `pods/exec`, and bind it to user `nina` with a RoleBinding `nina`.

<details>
<summary>Hint 1</summary>

`--resource=pods/exec`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rb14 create role debugger --verb=create --resource=pods/exec
kubectl -n rb14 create rolebinding nina --role=debugger --user=nina
```

In practice you would also grant `get` on `pods`, so that kubectl can look the Pod up first.

</details>
