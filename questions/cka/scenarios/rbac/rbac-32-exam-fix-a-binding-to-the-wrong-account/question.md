# Fix a binding to the wrong account

ServiceAccount `notifier` in Namespace `rx-bot` gets `Forbidden` when listing Events, although Role `event-reader` was created for it. Find the mistake and fix it.

<details>
<summary>Hint</summary>

Read the `subjects` of the RoleBinding. They can't always be edited into shape faster than recreated.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rx-bot delete rolebinding event-reader
kubectl -n rx-bot create rolebinding event-reader --role=event-reader --serviceaccount=rx-bot:notifier
```

</details>
