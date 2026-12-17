source /questions/_shared/exam.sh
fresh_ns tx-store
fresh_dir /course/troubleshoot-36
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: store, namespace: tx-store}
spec:
  selector:
    matchLabels: {app: store}
  template:
    metadata:
      labels: {app: store}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
EOF
kubectl -n tx-store create service clusterip store --tcp=80:80
kubectl -n tx-store patch svc store -p '{"spec":{"selector":{"app":"stor"}}}'
KUBEDRILL_SETUP
