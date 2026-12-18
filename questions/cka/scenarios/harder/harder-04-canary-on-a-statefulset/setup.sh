source /questions/_shared/constraint.sh
fresh_ns harder-04
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Service
metadata: {name: cache, namespace: harder-04}
spec: {clusterIP: None, selector: {app: cache}, ports: [{port: 80}]}
---
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: cache, namespace: harder-04}
spec:
  serviceName: cache
  replicas: 4
  podManagementPolicy: Parallel
  selector: {matchLabels: {app: cache}}
  template:
    metadata: {labels: {app: cache}}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: web
          image: nginx:1.26-alpine
YAML
kubectl -n harder-04 rollout status statefulset cache --timeout=180s
freeze h04 statefulset/cache harder-04 '{.metadata.uid} {.spec.replicas}'
