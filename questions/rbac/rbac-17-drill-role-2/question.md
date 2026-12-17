# Drill: Role and RoleBinding for a ServiceAccount (2/5)

In Namespace `drrbc17` ServiceAccount `deployer` exists. Allow it to **create deployments** in this Namespace, using a Role and a RoleBinding (both named `deployer`).

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drrbc17 create role deployer --verb=create --resource=deployments
kubectl -n drrbc17 create rolebinding deployer --role=deployer --serviceaccount=drrbc17:deployer
```

Try the next repetition without looking at the solution.

</details>
