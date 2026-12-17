source /questions/_shared/exam.sh
fresh_ns j-moss
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: moss-worker, namespace: j-moss}
spec:
  replicas: 1
  strategy: {type: Recreate}
  selector: {matchLabels: {app: moss-worker}}
  template:
    metadata: {labels: {app: moss-worker}}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: worker
          image: busybox:1.36
          command: [sh, -c, 'set -e; while true; do echo working; slep 5; done']
YAML
