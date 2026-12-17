# ClusterRole, but only in one Namespace

User `aylin` should have the permissions of the built-in ClusterRole `edit`, **only** in Namespace `rx-dev`. Create a binding named `aylin-edit` for that.

<details>
<summary>Hint</summary>

A RoleBinding can reference a ClusterRole.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rx-dev create rolebinding aylin-edit --clusterrole=edit --user=aylin
```

</details>
