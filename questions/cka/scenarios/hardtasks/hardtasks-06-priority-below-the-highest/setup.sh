source /questions/_shared/constraint.sh
fresh_dir /course/hard/6
for pc in $(kubectl get priorityclass -o name | grep -v '/system-' || true); do kubectl delete "$pc"; done
kubectl create priorityclass batch-low --value=1000
kubectl create priorityclass payments-top --value=75000
kubectl create priorityclass web-mid --value=40000
fresh_ns hard-priority
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: settler
  namespace: hard-priority
spec:
  replicas: 2
  selector:
    matchLabels: {app: settler}
  template:
    metadata:
      labels: {app: settler}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
YAML
kubectl -n hard-priority rollout status deploy/settler --timeout=180s
freeze h06 priorityclass/payments-top default '{.metadata.uid} {.value}'
