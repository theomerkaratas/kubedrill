source /questions/_shared/constraint.sh
fresh_ns harder-01
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: ResourceQuota
metadata: {name: team, namespace: harder-01}
spec: {hard: {requests.cpu: "1", requests.memory: 512Mi, pods: "6"}}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: api, namespace: harder-01}
spec:
  replicas: 3
  selector: {matchLabels: {app: api}}
  template:
    metadata: {labels: {app: api}}
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpien
          resources: {requests: {cpu: 500m, memory: 64Mi}}
          readinessProbe: {httpGet: {path: /healthz, port: 80}, periodSeconds: 2}
YAML
sleep 5
freeze h01q resourcequota/team harder-01 '{.spec.hard}'
freeze h01d deploy/api harder-01 '{.metadata.uid} {.spec.replicas}'
