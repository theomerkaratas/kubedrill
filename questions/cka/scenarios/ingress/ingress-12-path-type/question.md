# Too greedy

Ingress `auth` in Namespace `ig12` sends `/login` **and everything below it** to Service `auth`. It should match only `/login` itself. Fix it.

<details>
<summary>Hint 1</summary>

Change `pathType`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig12 patch ingress auth --type=json -p '[{"op":"replace","path":"/spec/rules/0/http/paths/0/pathType","value":"Exact"}]'
```

There is a third value, `ImplementationSpecific`, which means "ask your controller". Avoid it when you can.

</details>
