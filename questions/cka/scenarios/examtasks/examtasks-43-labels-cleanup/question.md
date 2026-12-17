# Delete only the right Pods

Namespace `examtasks-43` holds several Pods. Delete exactly the ones labelled `env=test` **and** `owner=alex`. Nothing else.

<details>
<summary>Hint</summary>

`kubectl delete pod -l key=value,key2=value2`. List with the selector first.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n examtasks-43 delete pod -l env=test,owner=alex
```

</details>
