source /questions/_shared/exam.sh
fresh_ns autoscaling-35
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: store, namespace: autoscaling-35}
spec:
  serviceName: store
  replicas: 2
  selector: {matchLabels: {app: store}}
  template:
    metadata: {labels: {app: store}}
    spec:
      terminationGracePeriodSeconds: 1
      containers: [{name: web, image: "nginx:1.27-alpine", resources: {requests: {cpu: 20m}}}]
YAML
