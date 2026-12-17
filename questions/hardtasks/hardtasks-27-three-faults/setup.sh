source /questions/_shared/exam.sh
fresh_ns hardtasks-27
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: {name: front, namespace: hardtasks-27}
spec:
  selector: {matchLabels: {app: front}}
  template:
    metadata: {labels: {app: front}}
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpien
          envFrom: [{configMapRef: {name: front-conf}}]
---
apiVersion: v1
kind: Service
metadata: {name: front, namespace: hardtasks-27}
spec:
  selector: {app: fornt}
  ports: [{port: 80}]
YAML
