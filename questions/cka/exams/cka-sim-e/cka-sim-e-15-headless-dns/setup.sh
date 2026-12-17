source /questions/_shared/exam.sh
fresh_ns e-shards
fresh_dir /course/sim-e/15
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: shard, namespace: e-shards}
spec:
  serviceName: shard-hl
  replicas: 2
  selector: {matchLabels: {app: shard}}
  template:
    metadata: {labels: {app: shard}}
    spec:
      terminationGracePeriodSeconds: 2
      containers:
        - name: shard
          image: nginx:1.27-alpine
YAML
