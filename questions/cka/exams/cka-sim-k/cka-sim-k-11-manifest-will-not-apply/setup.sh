source /questions/_shared/exam.sh
fresh_ns k-ledger
fresh_dir /course/sim-k/11
put /course/sim-k/11/app.yaml <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: ledger-app
  namespace: k-ledger
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: app
      image: nginx:1.27-alpine
      resources:
        requests:
          cpu: 400m # req
          memory: 512Mi # req
        limits:
          cpu: 200m
          memory: 128Mi
YAML
