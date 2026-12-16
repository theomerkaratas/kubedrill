# 403

A reporting job runs as ServiceAccount `reporter` in Namespace `ts-audit`. It fails with:

```text
pods is forbidden: User "system:serviceaccount:ts-audit:reporter" cannot list resource "pods"
```

Fix the permissions so that it can `get` and `list` Pods in that Namespace. It must not get any other permissions.

<details>
<summary>Hint 1</summary>

Follow the chain: which RoleBinding names the ServiceAccount, and which Role does it point to?

</details>

<details>
<summary>Hint 2</summary>

`kubectl auth can-i list pods -n ts-audit --as=system:serviceaccount:ts-audit:reporter` tests it without running the job.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-audit describe rolebinding reporter
kubectl -n ts-audit describe role pod-reader

kubectl -n ts-audit patch role pod-reader --type=json -p '[{"op":"add","path":"/rules/0/verbs/-","value":"list"}]'
kubectl auth can-i list pods -n ts-audit --as=system:serviceaccount:ts-audit:reporter
```

`get` reads one object by name and `list` reads the collection. They are separate verbs.

</details>
