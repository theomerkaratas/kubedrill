source /questions/_shared/exam.sh
fresh_ns e-edge
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: ConfigMap
metadata: {name: edge-config, namespace: e-edge}
immutable: true
data:
  TLS_PROTOCOLS: "TLSv1.2 TLSv1.3"
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: edge, namespace: e-edge}
spec:
  replicas: 1
  strategy: {type: Recreate}
  selector: {matchLabels: {app: edge}}
  template:
    metadata: {labels: {app: edge}}
    spec:
      terminationGracePeriodSeconds: 2
      containers:
        - name: edge
          image: nginx:1.27-alpine
          envFrom: [{configMapRef: {name: edge-config}}]
YAML
kubectl -n e-edge rollout status deployment edge --timeout=180s
