# Remove a dangerous permission

Role `reporting` in Namespace `rx-audit` should only allow `get` and `list` on Pods. Someone also gave it `delete`. Fix the Role.

<details>
<summary>Hint</summary>

`kubectl edit role`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rx-audit patch role reporting --type=json -p '[{"op":"replace","path":"/rules/0/verbs","value":["get","list"]}]'
```

</details>
