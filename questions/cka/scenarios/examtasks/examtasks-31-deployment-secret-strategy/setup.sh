source /questions/_shared/exam.sh
fresh_ns team-hydra
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: portal, namespace: team-hydra}
spec:
  replicas: 3
  selector: {matchLabels: {app: portal}}
  template:
    metadata: {labels: {app: portal}}
    spec:
      terminationGracePeriodSeconds: 2
      containers:
        - name: portal
          image: nginx:1.27-alpine
YAML
