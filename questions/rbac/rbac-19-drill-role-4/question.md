# Drill: Role and RoleBinding for a ServiceAccount (4/5)

In Namespace `drrbc19` ServiceAccount `auditor` exists. Allow it to **list services** in this Namespace, using a Role and a RoleBinding (both named `auditor`).

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drrbc19 create role auditor --verb=list --resource=services
kubectl -n drrbc19 create rolebinding auditor --role=auditor --serviceaccount=drrbc19:auditor
```

Try the next repetition without looking at the solution.

</details>
