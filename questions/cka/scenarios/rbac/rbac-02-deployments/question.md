# API groups in a Role

ServiceAccount `bot` in Namespace `rb02` should deploy software: allow it to `get`, `list`, `create` and `update` **Deployments** in that Namespace, with a Role and RoleBinding called `deployer`.

<details>
<summary>Hint 1</summary>

Which API group are Deployments in?

</details>

<details>
<summary>Hint 2</summary>

With kubectl you can write `--resource=deployments.apps`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rb02 create role deployer --verb=get,list,create,update --resource=deployments.apps
kubectl -n rb02 create rolebinding deployer --role=deployer --serviceaccount=rb02:bot
```

Look at the result with `kubectl -n rb02 get role deployer -o yaml`: `apiGroups: [apps]`.

</details>
