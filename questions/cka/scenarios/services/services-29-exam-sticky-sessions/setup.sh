source /questions/_shared/exam.sh
fresh_ns dx-cart
fresh_dir /course/services-29
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: cart, namespace: dx-cart}
spec:
  selector:
    matchLabels: {app: cart}
  template:
    metadata:
      labels: {app: cart}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
EOF
kubectl -n dx-cart create service clusterip cart --tcp=80:80
KUBEDRILL_SETUP
