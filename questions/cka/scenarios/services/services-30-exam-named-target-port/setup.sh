source /questions/_shared/exam.sh
fresh_ns dx-api
fresh_dir /course/services-30
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: api, namespace: dx-api}
spec:
  selector:
    matchLabels: {app: api}
  template:
    metadata:
      labels: {app: api}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine", ports: [{name: http, containerPort: 80}]}
EOF
KUBEDRILL_SETUP
