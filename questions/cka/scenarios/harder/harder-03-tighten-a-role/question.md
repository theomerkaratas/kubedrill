# Take rights away from a CI account

ServiceAccount `ci` in Namespace `harder-03` is allowed far more than it needs. Change its Role `ci-deployer` so that `ci` can:

- create, update and patch Deployments, and get and list them
- get, list and watch Pods, and read their logs
- get ConfigMaps

and can do **nothing else**: it must not read Secrets, and it must not delete anything.

**Constraints**
- Edit the Role: do **not** delete it or change the RoleBinding

<details>
<summary>Hint</summary>

`kubectl auth can-i --as=system:serviceaccount:harder-03:ci <verb> <resource> -n harder-03` shows what the account can do now. Edit the Role itself.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n harder-03 apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata: {name: ci-deployer, namespace: harder-03}
rules:
  - apiGroups: [apps]
    resources: [deployments]
    verbs: [get, list, create, update, patch]
  - apiGroups: [""]
    resources: [pods, pods/log]
    verbs: [get, list, watch]
  - apiGroups: [""]
    resources: [configmaps]
    verbs: [get]
EOF
```

</details>
