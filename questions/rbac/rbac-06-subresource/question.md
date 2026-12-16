# Logs are a separate permission

ServiceAccount `bot` in Namespace `rb06` can already list Pods, but `kubectl logs` fails for it. Fix it with an additional Role and RoleBinding called `log-reader`. It must **not** be able to `exec` into Pods.

<details>
<summary>Hint 1</summary>

The resource is `pods/log`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl create role log-reader --verb=get --resource=pods/log`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rb06 create role log-reader --verb=get --resource=pods/log
kubectl -n rb06 create rolebinding log-reader --role=log-reader --serviceaccount=rb06:bot
```

Permissions add up: the old Role still grants listing Pods, the new one adds logs.

</details>
