source /questions/_shared/exam.sh
fresh_ns catalog
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: search, namespace: catalog}
spec:
  replicas: 1
  strategy: {type: Recreate}
  selector: {matchLabels: {app: search}}
  template:
    metadata: {labels: {app: search}}
    spec:
      containers:
        - name: search
          image: nginx:1.27-alpine
          resources:
            requests: {cpu: "500", memory: 128m}
            limits: {cpu: "1000", memory: 256m}
YAML
