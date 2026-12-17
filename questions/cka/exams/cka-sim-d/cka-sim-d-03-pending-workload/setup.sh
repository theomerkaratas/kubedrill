source /questions/_shared/exam.sh
fresh_ns d-media
fresh_dir /course/sim-d/3
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: render, namespace: d-media}
spec:
  replicas: 2
  selector: {matchLabels: {app: render}}
  template:
    metadata: {labels: {app: render}}
    spec:
      terminationGracePeriodSeconds: 2
      containers:
        - name: render
          image: nginx:1.27-alpine
          resources:
            requests: {cpu: "250", memory: 128Mi}
            limits: {cpu: "500", memory: 256Mi}
YAML
