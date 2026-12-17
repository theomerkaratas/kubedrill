source /questions/_shared/exam.sh
fresh_ns d-billing
fresh_dir /course/sim-d/1
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: billing-api, namespace: d-billing}
spec:
  replicas: 1
  strategy: {type: Recreate}
  selector: {matchLabels: {app: billing-api}}
  template:
    metadata: {labels: {app: billing-api}}
    spec:
      terminationGracePeriodSeconds: 2
      containers:
        - name: api
          image: busybox:1.36
          command: [sh, -c, 'if [ -z "$LISTEN_PORT" ]; then echo "fatal: environment variable LISTEN_PORT is not set"; exit 1; fi; echo "listening on $LISTEN_PORT"; sleep infinity']
YAML
