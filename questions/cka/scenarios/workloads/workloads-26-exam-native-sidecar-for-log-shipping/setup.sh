source /questions/_shared/exam.sh
fresh_ns wx-ledger
fresh_dir /course/workloads-26
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<EOF
apiVersion: apps/v1
kind: Deployment
metadata: {name: ledger, namespace: wx-ledger}
spec:
  selector:
    matchLabels: {app: ledger}
  template:
    metadata:
      labels: {app: ledger}
    spec:
      terminationGracePeriodSeconds: 0
      volumes: [{name: logs, emptyDir: {}}]
      containers:
        - name: app
          image: busybox:1.36
          command: [sh, -c, "while true; do echo entry >> /var/log/ledger/app.log; sleep 2; done"]
          volumeMounts: [{name: logs, mountPath: /var/log/ledger}]
EOF
KUBEDRILL_SETUP
