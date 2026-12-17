source /questions/_shared/exam.sh
fresh_ns mx-long
fresh_dir /course/monitoring-35
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: importer
  namespace: mx-long
  labels: {app: importer}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, 'seq 5000 | sed "s/^/row /"; sleep 1d']
EOF
kubectl -n mx-long wait --for=condition=Ready pod/importer --timeout=180s
sleep 3
KUBEDRILL_SETUP
