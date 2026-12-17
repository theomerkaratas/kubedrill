source /questions/_shared/exam.sh
fresh_ns i-lobby
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: ConfigMap
metadata: {name: lobby-conf, namespace: i-lobby}
data:
  default.conf: |
    server {
      listen 81;
      location / { return 200 "lobby
"; }
    }
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: lobby-web, namespace: i-lobby}
spec:
  replicas: 1
  strategy: {type: Recreate}
  selector: {matchLabels: {app: lobby-web}}
  template:
    metadata: {labels: {app: lobby-web}}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: web
          image: nginx:1.27-alpine
          volumeMounts: [{name: conf, mountPath: /etc/nginx/conf.d}]
          readinessProbe:
            periodSeconds: 3
            httpGet: {path: /, port: 80}
      volumes:
        - name: conf
          configMap: {name: lobby-config}
YAML
