# Logs but not exec

Group `support` may list Pods and **read their logs** in Namespace `rx-support`, but must not exec into them. Create Role `log-reader` and RoleBinding `log-reader`.

<details>
<summary>Hint</summary>

Logs are the subresource `pods/log`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rx-support create role log-reader --verb=get,list --resource=pods,pods/log
kubectl -n rx-support create rolebinding log-reader --role=log-reader --group=support
```

</details>
