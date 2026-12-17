# Cut a ClusterRole down to one permission

ServiceAccount `inventory-bot` in Namespace `h-inventory` is bound to ClusterRole `h-inventory-role` through ClusterRoleBinding `h-inventory-binding`. All three exist already, but the role grants far too much.

Change the permissions so that the ServiceAccount can **only `get` Namespaces**, cluster-wide.

To test it, impersonate the full name: `--as=system:serviceaccount:h-inventory:inventory-bot`.

<details>
<summary>Hint</summary>

`kubectl edit clusterrole h-inventory-role`. Leave one rule.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch clusterrole h-inventory-role --type=json -p '[{"op":"replace","path":"/rules","value":[{"apiGroups":[""],"resources":["namespaces"],"verbs":["get"]}]}]'
```

</details>
