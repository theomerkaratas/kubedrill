# Look but don't list secrets

In `rbac-36` create Role `log-reader` that allows `get` and `list` on Pods and `get` on Pod **logs**, and bind it to user `nora` with RoleBinding `log-reader`.

<details>
<summary>Hint</summary>

`--resource=pods/log` or two rules in YAML.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata: {name: log-reader, namespace: rbac-36}
rules:
  - {apiGroups: [""], resources: [pods], verbs: [get, list]}
  - {apiGroups: [""], resources: [pods/log], verbs: [get]}
YAML
kubectl -n rbac-36 create rolebinding log-reader --role=log-reader --user=nora
```

</details>
