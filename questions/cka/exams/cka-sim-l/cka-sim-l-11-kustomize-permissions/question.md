# An application that cannot list Pods

An application which watches the Pods of Namespace `l-dash` was deployed from a Kustomize configuration:

```
kubectl apply -k /course/sim-l/11/dashboard/overlays/dev
```

It runs as ServiceAccount `dashboard-sa` and currently can't list the Pods, because its permissions are insufficient. Fix the **`overlays/dev` configuration**, so that the ServiceAccount can `get`, `list` and `watch` Pods in `l-dash`, and apply it.

<details>
<summary>Hint</summary>

Render it first with `kubectl kustomize`. The Role comes from the base: a patch in the overlay can change it.

</details>

<details>
<summary>Show solution</summary>

```bash
d=/course/sim-l/11/dashboard/overlays/dev
cat > $d/role-patch.yaml <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: dashboard-role
rules:
  - apiGroups: [""]
    resources: [pods]
    verbs: [get, list, watch]
EOF
printf 'patches:
  - path: role-patch.yaml
' >> $d/kustomization.yaml
kubectl apply -k $d
```

</details>
