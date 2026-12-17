source /questions/_shared/exam.sh
fresh_ns mx-orders
fresh_dir /course/monitoring-26
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: orders
  namespace: mx-orders
  labels: {app: orders}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, 'for i in 1 2 3 4; do echo ERROR timeout $i; echo INFO ok $i; done; sleep 1d']
EOF
kubectl -n mx-orders wait --for=condition=Ready pod/orders --timeout=180s
KUBEDRILL_SETUP
