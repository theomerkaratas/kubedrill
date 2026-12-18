source /questions/_shared/constraint.sh
fresh_ns harder-05
kubectl -n harder-05 create secret generic db-pass --from-literal=password=0ld-p4ss
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: app, namespace: harder-05}
spec:
  replicas: 3
  strategy: {type: RollingUpdate, rollingUpdate: {maxUnavailable: 1, maxSurge: 0}}
  selector: {matchLabels: {app: app}}
  template:
    metadata: {labels: {app: app}}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: web
          image: nginx:1.27-alpine
          env: [{name: DB_PASS, valueFrom: {secretKeyRef: {name: db-pass, key: password}}}]
          readinessProbe: {httpGet: {path: /, port: 80}, periodSeconds: 2}
YAML
kubectl -n harder-05 rollout status deployment app --timeout=180s
freeze h05 deploy/app harder-05 '{.metadata.uid}'
