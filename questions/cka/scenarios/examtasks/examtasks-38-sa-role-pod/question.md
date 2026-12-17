# An identity for a Pod

In Namespace `examtasks-38`: create ServiceAccount `lister`, allow it to `get` and `list` ConfigMaps in this Namespace (Role `cm-reader`, RoleBinding `cm-reader`), and run Pod `probe` (image `nginx:1.27-alpine`) as that ServiceAccount.

<details>
<summary>Hint</summary>

`kubectl create sa`, `create role`, `create rolebinding --serviceaccount=ns:name`, and `spec.serviceAccountName`.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n examtasks-38"
$n create sa lister
$n create role cm-reader --verb=get,list --resource=configmaps
$n create rolebinding cm-reader --role=cm-reader --serviceaccount=examtasks-38:lister
$n run probe --image=nginx:1.27-alpine --overrides='{"spec":{"serviceAccountName":"lister"}}'
```

</details>
