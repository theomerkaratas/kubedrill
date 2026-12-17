# Take one permission away

Role `developer` in `rbac-40` lets developers read Secrets, which it must not. Remove that, and keep their access to Pods and ConfigMaps.

<details>
<summary>Hint</summary>

`kubectl edit role`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rbac-40 patch role developer --type=json -p '[{"op":"replace","path":"/rules/0/resources","value":["pods","configmaps"]}]'
```

</details>
