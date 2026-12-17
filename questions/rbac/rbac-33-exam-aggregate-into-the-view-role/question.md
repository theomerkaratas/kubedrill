# Aggregate into the view role

Everybody with the built-in ClusterRole `view` should also be able to `get` and `list` StorageClasses. Do **not** edit `view`. Create ClusterRole `rx-view-storage` that is aggregated into it.

<details>
<summary>Hint</summary>

Label `rbac.authorization.k8s.io/aggregate-to-view: "true"`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: rx-view-storage
  labels: {rbac.authorization.k8s.io/aggregate-to-view: "true"}
rules:
  - {apiGroups: [storage.k8s.io], resources: [storageclasses], verbs: [get, list]}
EOF
```

</details>
