source /questions/_shared/exam.sh
fresh_ns sx-legacy
fresh_dir /course/scheduling-30
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: invoice, namespace: sx-legacy}
spec:
  schedulerName: batch-scheduler-v1
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "nginx:1.27-alpine"}
EOF
KUBEDRILL_SETUP
