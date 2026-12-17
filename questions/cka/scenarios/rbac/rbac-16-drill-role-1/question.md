# Drill: Role and RoleBinding for a ServiceAccount (1/5)

In Namespace `drrbc16` ServiceAccount `viewer` exists. Allow it to **get and list pods** in this Namespace, using a Role and a RoleBinding (both named `viewer`).

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drrbc16 create role viewer --verb=get,list --resource=pods
kubectl -n drrbc16 create rolebinding viewer --role=viewer --serviceaccount=drrbc16:viewer
```

Try the next repetition without looking at the solution.

</details>
