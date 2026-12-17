# A binding that grants nothing

ServiceAccount `ci` in `rbac-42` is bound to Role `ci-role` and still gets `Forbidden`. Fix the RoleBinding.

<details>
<summary>Hint</summary>

`kubectl get rolebinding ci -o yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rbac-42 patch rolebinding ci --type=json -p '[{"op":"replace","path":"/subjects/0/namespace","value":"rbac-42"}]'
```

</details>
