source /questions/_shared/constraint.sh
fresh_ns crm
fresh_ns crm-data
kubectl -n crm-data create service clusterip postgres --tcp=5432:5432
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: portal
  namespace: crm
spec:
  replicas: 1
  selector:
    matchLabels: {app: portal}
  template:
    metadata:
      labels: {app: portal}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
YAML
kubectl -n crm rollout status deploy/portal --timeout=180s
freeze t15d deploy/portal crm "$SAME_SPEC"
freeze t15s service/postgres crm-data '{.metadata.uid} {.spec}'
