# Your first Role and RoleBinding

ServiceAccount `bot` exists in Namespace `rb01`. Allow it to `get` and `list` Pods in that Namespace:

1. Create a Role `pod-reader`
2. Bind it to `bot` with a RoleBinding `pod-reader`

<details>
<summary>Hint 1</summary>

`kubectl create role --help`

</details>

<details>
<summary>Hint 2</summary>

`kubectl create rolebinding --help`: the flag is `--serviceaccount=namespace:name`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rb01 create role pod-reader --verb=get,list --resource=pods
kubectl -n rb01 create rolebinding pod-reader --role=pod-reader --serviceaccount=rb01:bot
```

A Role alone grants nothing. Nothing happens until a binding connects it to someone.

</details>
