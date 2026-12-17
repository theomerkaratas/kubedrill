source /questions/_shared/exam.sh
fresh_ns mx-pay
fresh_dir /course/monitoring-27
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: payout
  namespace: mx-pay
  labels: {app: payout}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, 'if [ -f /dev/termination-log ] && [ -s /dev/termination-log ]; then sleep 1d; fi; echo fatal: ledger locked; sleep 5; exit 1']
EOF
for i in $(seq 40); do [ "$(kubectl -n mx-pay get pod payout -o jsonpath='{.status.containerStatuses[0].restartCount}' 2>/dev/null)" -ge 1 ] 2>/dev/null && break; sleep 3; done
KUBEDRILL_SETUP
