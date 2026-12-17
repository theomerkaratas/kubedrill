# Forbidden by whom?

User `sam` cannot create the Pod in `/course/ad10/pod.yaml` in Namespace `ad10` (try it with `--as=sam`). Make it work by granting what is missing with a Role and RoleBinding, both named `sam`. Then create the Pod as `sam`. Do not change the Namespace or the file.

<details>
<summary>Hint 1</summary>

The first error is about permissions.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ad10 create role sam --verb=create,get --resource=pods
kubectl -n ad10 create rolebinding sam --role=sam --user=sam
kubectl -n ad10 create -f /course/ad10/pod.yaml --as=sam
```

RBAC had to say yes before admission was even asked.

</details>
