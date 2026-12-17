# Allowed to scale, nothing more

ServiceAccount `autoscale-bot` in `rbac-38` must be able to scale Deployments (`get` and `patch` on their `scale` subresource) and must **not** be able to delete them. Create Role and RoleBinding `scaler`.

<details>
<summary>Hint</summary>

`resources: [deployments/scale]` in apiGroup `apps`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rbac-38 create sa autoscale-bot
kubectl apply -f - <<YAML
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata: {name: scaler, namespace: rbac-38}
rules:
  - {apiGroups: [apps], resources: [deployments/scale], verbs: [get, patch]}
YAML
kubectl -n rbac-38 create rolebinding scaler --role=scaler --serviceaccount=rbac-38:autoscale-bot
```

</details>
