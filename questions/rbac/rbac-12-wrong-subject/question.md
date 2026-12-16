# The binding that binds nobody

ServiceAccount `deployer` in Namespace `rb12` should be able to list Pods there, but gets Forbidden. The Role is correct. Fix the RoleBinding `deployer`.

<details>
<summary>Hint 1</summary>

`kubectl -n rb12 describe rolebinding deployer`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rb12 patch rolebinding deployer --type=json -p '[{"op":"replace","path":"/subjects/0/name","value":"deployer"}]'
```

Subjects can be edited. The `roleRef` can not: for that you delete and recreate the binding.

</details>
