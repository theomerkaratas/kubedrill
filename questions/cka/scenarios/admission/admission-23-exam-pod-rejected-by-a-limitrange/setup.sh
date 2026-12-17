source /questions/_shared/exam.sh
fresh_ns jx-max
fresh_dir /course/admission-23
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: LimitRange
metadata: {name: caps, namespace: jx-max}
spec:
  limits:
    - type: Container
      max: {memory: 256Mi}
EOF
sleep 3
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: render, namespace: jx-max}
spec:
  selector:
    matchLabels: {app: render}
  template:
    metadata:
      labels: {app: render}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine", resources: {limits: {memory: 2Gi}, requests: {memory: 128Mi}}}
EOF
KUBEDRILL_SETUP
