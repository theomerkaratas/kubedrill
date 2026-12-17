source /questions/_shared/exam.sh
fresh_ns l-dash
fresh_dir /course/sim-l/11
node_sh <<'SH'
b=/course/sim-l/11/dashboard/base; o=/course/sim-l/11/dashboard/overlays/dev
mkdir -p $b $o
cat > $b/app.yaml <<'YAML'
apiVersion: v1
kind: ServiceAccount
metadata:
  name: dashboard-sa
---
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: dashboard-role
rules:
  - apiGroups: [""]
    resources: [configmaps]
    verbs: [get]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: dashboard-binding
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: Role
  name: dashboard-role
subjects:
  - kind: ServiceAccount
    name: dashboard-sa
    namespace: l-dash
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: dashboard
spec:
  selector:
    matchLabels: {app: dashboard}
  template:
    metadata:
      labels: {app: dashboard}
    spec:
      serviceAccountName: dashboard-sa
      containers:
        - name: web
          image: nginx:1.27-alpine
YAML
printf 'resources:
  - app.yaml
' > $b/kustomization.yaml
printf 'namespace: l-dash
resources:
  - ../../base
' > $o/kustomization.yaml
kubectl apply -k $o
SH
