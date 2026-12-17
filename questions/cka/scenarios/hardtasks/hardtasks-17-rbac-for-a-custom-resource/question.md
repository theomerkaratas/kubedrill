# RBAC for a custom resource

A CRD for database backups is installed. ServiceAccount `backup-bot` in Namespace `hard-operator` must be able to:

- get, list and watch those backup resources in its Namespace
- update their `status`

It must not be able to create or delete them.

Also write the full name of the CRD into `/course/hard/17/crd-name`.

<details>
<summary>Hint</summary>

`kubectl get crd` and `kubectl api-resources`.

</details>

<details>
<summary>Show solution</summary>

```bash
echo dbbackups.ops.kubedrill.io > /course/hard/17/crd-name
kubectl apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata: {name: backup-bot, namespace: hard-operator}
rules:
  - apiGroups: [ops.kubedrill.io]
    resources: [dbbackups]
    verbs: [get, list, watch]
  - apiGroups: [ops.kubedrill.io]
    resources: [dbbackups/status]
    verbs: [update]
EOF
kubectl -n hard-operator create rolebinding backup-bot --role=backup-bot --serviceaccount=hard-operator:backup-bot
```

</details>
