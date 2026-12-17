# Drill: Role and RoleBinding for a ServiceAccount (5/5)

In Namespace `drrbc20` ServiceAccount `runner` exists. Allow it to **create jobs** in this Namespace, using a Role and a RoleBinding (both named `runner`).

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drrbc20 create role runner --verb=create --resource=jobs
kubectl -n drrbc20 create rolebinding runner --role=runner --serviceaccount=drrbc20:runner
```

Try the next repetition without looking at the solution.

</details>
