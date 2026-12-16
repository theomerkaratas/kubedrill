# Access to one object only

In Namespace `rb05` there are two ConfigMaps. ServiceAccount `bot` may `get` and `update` **only** the one called `feature-flags`. Create a Role and RoleBinding `flags`.

<details>
<summary>Hint 1</summary>

`kubectl create role` has a flag `--resource-name`.

</details>

<details>
<summary>Hint 2</summary>

`--verb=get,update --resource=configmaps --resource-name=feature-flags`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rb05 create role flags --verb=get,update --resource=configmaps --resource-name=feature-flags
kubectl -n rb05 create rolebinding flags --role=flags --serviceaccount=rb05:bot
```

`list` can not be restricted this way in a useful manner, which is why it is not part of the task.

</details>
