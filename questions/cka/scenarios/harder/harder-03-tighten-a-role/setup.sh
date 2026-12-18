source /questions/_shared/constraint.sh
fresh_ns harder-03
kubectl -n harder-03 create serviceaccount ci
kubectl apply -f - <<'YAML'
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata: {name: ci-deployer, namespace: harder-03}
rules:
  - apiGroups: [apps]
    resources: [deployments]
    verbs: ["*"]
  - apiGroups: [""]
    resources: [pods, pods/log, configmaps, secrets]
    verbs: [get, list, watch, delete]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata: {name: ci-deployer, namespace: harder-03}
roleRef: {apiGroup: rbac.authorization.k8s.io, kind: Role, name: ci-deployer}
subjects: [{kind: ServiceAccount, name: ci, namespace: harder-03}]
YAML
freeze h03r role/ci-deployer harder-03 '{.metadata.uid}'
freeze h03b rolebinding/ci-deployer harder-03 '{.metadata.uid} {.subjects} {.roleRef}'
