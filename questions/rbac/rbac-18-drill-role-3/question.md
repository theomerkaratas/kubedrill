# Drill: Role and RoleBinding for a ServiceAccount (3/5)

In Namespace `drrbc18` ServiceAccount `cleaner` exists. Allow it to **delete configmaps** in this Namespace, using a Role and a RoleBinding (both named `cleaner`).

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drrbc18 create role cleaner --verb=delete --resource=configmaps
kubectl -n drrbc18 create rolebinding cleaner --role=cleaner --serviceaccount=drrbc18:cleaner
```

Try the next repetition without looking at the solution.

</details>
